/**
******************************************************************************
* @file    main.c
* @author  ST
* @version V2.0.0
* @date    05-December-2018
* @brief   STM32 Cube HAL and Contiki 6LoWPAN Initialization, infinite main loop.
******************************************************************************
* @attention
*
* <h2><center>&copy; COPYRIGHT(c) 2018 STMicroelectronics</center></h2>
*
* Redistribution and use in source and binary forms, with or without modification,
* are permitted provided that the following conditions are met:
*   1. Redistributions of source code must retain the above copyright notice,
*      this list of conditions and the following disclaimer.
*   2. Redistributions in binary form must reproduce the above copyright notice,
*      this list of conditions and the following disclaimer in the documentation
*      and/or other materials provided with the distribution.
*   3. Neither the name of STMicroelectronics nor the names of its contributors
*      may be used to endorse or promote products derived from this software
*      without specific prior written permission.
*
* THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
* AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
* IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
* DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
* FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
* DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
* SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
* CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
* OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
* OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
*
******************************************************************************
*/
/* Includes ------------------------------------------------------------------*/

#include <stdio.h>
#include "string.h"
#include <stdlib.h>
#include "main.h"
#include "cube_hal.h"
#include "radio_shield_config.h"
#include "radio-driver.h"
#include "process.h"
#include "low-power.h"
#include "contiki-st-radio-main.h"
#include "er-coap-observe.h"
#include "er-coap-engine.h"
#include "lwm2m-engine.h"
#include "stm32f4xx_hal_i2c.h"
#include "stm32f4xx_hal.h"
#ifndef APPLICATION_CBOR
#define APPLICATION_CBOR 11543
#endif

/** Definir dirección del servidor LwM2M */
#define LWM2M_SERVER_ADDRESS "f8dc:7a70:3679::100"  // Cambiar según tu configuración de red
#define SERVER_PORT UIP_HTONS(5683)    // Puerto estándar de CoAP
#define PRINTF(...) printf(__VA_ARGS__)
#define T9602_I2C_ADDR  0x28  // Dirección I2C del sensor T9602

/** Definir nombre del endpoint (identificación del dispositivo en el servidor) */
#define CLIENT_NAME "stm32-device"

#ifndef REGISTER_WITH_LWM2M_BOOTSTRAP_SERVER
#define REGISTER_WITH_LWM2M_BOOTSTRAP_SERVER 0
#endif

#ifndef REGISTER_WITH_LWM2M_SERVER
#define REGISTER_WITH_LWM2M_SERVER 1
#endif
/** @defgroup Udp_receiver
  * @{
  */

/** @addtogroup Udp_receiver
  * @{
  */

/* Private function prototypes -----------------------------------------------*/
static void _print_fw_info(void);
/*----------------------------------------------------------------------------*/
extern UART_HandleTypeDef UartHandle;
/*----------------------------------------------------------------------------*/
#if LP_PERIPHERAL_IN_SLEEP
int from_sleep = 0;
#endif /*LP_PERIPHERAL_IN_SLEEP*/
/*----------------------------------------------------------------------------*/
// Declaración del handler I2C
I2C_HandleTypeDef hi2c1;
// Funciones de inicialización
void MX_I2C1_Init(void)
{
  hi2c1.Instance = I2C1;
  hi2c1.Init.ClockSpeed = 100000;
  hi2c1.Init.DutyCycle = I2C_DUTYCYCLE_2;
  hi2c1.Init.OwnAddress1 = 0;
  hi2c1.Init.AddressingMode = I2C_ADDRESSINGMODE_7BIT;
  hi2c1.Init.DualAddressMode = I2C_DUALADDRESS_DISABLE;
  hi2c1.Init.OwnAddress2 = 0;
  hi2c1.Init.GeneralCallMode = I2C_GENERALCALL_DISABLE;
  hi2c1.Init.NoStretchMode = I2C_NOSTRETCH_DISABLE;
  if (HAL_I2C_Init(&hi2c1) != HAL_OK) {
    while (1); // o error_handler();
  }
}
void HAL_I2C_MspInit(I2C_HandleTypeDef* i2cHandle)
{
    GPIO_InitTypeDef GPIO_InitStruct = {0};

    if(i2cHandle->Instance == I2C1)
    {
        __HAL_RCC_GPIOB_CLK_ENABLE();
        __HAL_RCC_I2C1_CLK_ENABLE();

        /**I2C1 GPIO Configuration
        PB6     ------> I2C1_SCL
        PB7     ------> I2C1_SDA
        */
        GPIO_InitStruct.Pin = GPIO_PIN_8 | GPIO_PIN_9;
        GPIO_InitStruct.Mode = GPIO_MODE_AF_OD;
        GPIO_InitStruct.Pull = GPIO_PULLUP;
        GPIO_InitStruct.Speed = GPIO_SPEED_FREQ_VERY_HIGH;
        GPIO_InitStruct.Alternate = GPIO_AF4_I2C1;
        HAL_GPIO_Init(GPIOB, &GPIO_InitStruct);
    }
}


static void
setup_lwm2m_servers(void)
{
#ifdef LWM2M_SERVER_ADDRESS
  uip_ipaddr_t addr;
  if(uiplib_ipaddrconv(LWM2M_SERVER_ADDRESS, &addr)) {
    //lwm2m_engine_register_with_bootstrap_server(&addr, 0);
    lwm2m_engine_register_with_server(&addr, 0);
  }
#endif /* LWM2M_SERVER_ADDRESS */

  //lwm2m_engine_use_bootstrap_server(REGISTER_WITH_LWM2M_BOOTSTRAP_SERVER);
  lwm2m_engine_use_registration_server(REGISTER_WITH_LWM2M_SERVER);
}
void setup_implicit_observe(void)
{
  const char *uri = "/3303";
  const char *uri1 = "/3304";
  int uri_len = strlen(uri);
  int uri1_len = strlen(uri1);
  uip_ipaddr_t addr;
  //uip_ipaddr_t *my_ip = &uip_ds6_if.addr_list[0].ipaddr;
  uiplib_ipaddrconv(LWM2M_SERVER_ADDRESS, &addr);
  uint8_t token[4];
  token[0] = 0x6e; // penúltimo byte de IP
  token[1] = 0x33; // último byte de IP
  token[2] = 0x00;
  token[3] = 0x14; // OBS_ID para objeto 3200 (digital input)

  uint8_t token1[4];
   token1[0] = 0x6e; // penúltimo byte de IP
   token1[1] = 0x33; // último byte de IP
   token1[2] = 0x00;
   token1[3] = 0x16; // OBS_ID para objeto 3200 (digital input)

  //add_observer(&addr, SERVER_PORT,
                    //token, sizeof(token),uri,uri_len);
  add_observer(&addr, SERVER_PORT,
                    token, sizeof(token),uri,uri_len);
  add_observer(&addr, SERVER_PORT,
                    token1, sizeof(token1),uri1,uri1_len);
}
static struct ctimer observe_timer;
static void
delayed_observe_callback(void *ptr)
{
  printf("️ Añadiendo observadores implícitos...\n");
  setup_implicit_observe();
}

int main()
{
    HAL_Init();
    /* Configure the system clock */
    SystemClock_Config();

    HAL_EnableDBGStopMode();
    
    MX_GPIO_Init();
    USARTConfig();
    MX_I2C1_Init();
#if MCU_LOW_POWER
    if (USER_CLOCK_FREQUENCY != DEFAULT_CLOCK_FREQUENCY) {
  	  HAL_RCC_DeInit();
	  LP_sysclk_config(USER_CLOCK_FREQUENCY);
  	  MX_GPIO_Init();
  	  HAL_UART_DeInit(&UartHandle);
  	  USARTConfig();
    }
#endif /*MCU_LOW_POWER*/

    /* Initialize LEDs */
    BSP_LED_Init(LED2);

    RadioShieldLedInit(RADIO_SHIELD_LED);

    BSP_PB_Init(BUTTON_USER, BUTTON_MODE_EXTI);

    /* Initialize RTC */
    RTC_Config();
    RTC_TimeStampConfig();

    _print_fw_info();

    Stack_6LoWPAN_Init();                  // 1. Red primero

    lwm2m_engine_init();                   // 2. Motor LWM2M

    lwm2m_engine_register_default_objects(); // 3. Primero registrar objetos estándar

    ipso_objects_init();                  // 4. Luego objetos IPSO
    //ipso_ucifi_init();
    //ipso_mesh_connectivity_init();// 5. Luego UCIFI
    // Asegurarse de que todos los objetos estén registrados antes de pasar al paso 6

    setup_lwm2m_servers();                // 6. Configura servidor (con todos los objetos ya disponibles)
    uint8_t data[4];
    HAL_StatusTypeDef status = HAL_I2C_Master_Receive(&hi2c1, T9602_I2C_ADDR << 1, data, 4, HAL_MAX_DELAY);
    if (status == HAL_OK) {
        printf(" Sensor detectado: %02X %02X %02X %02X\n", data[0], data[1], data[2], data[3]);
    } else {
        printf(" Error I2C: %d\n", status); // Imprime el código HAL_ERROR, HAL_BUSY, etc.
    }
    ctimer_set(&observe_timer, CLOCK_SECOND * 60, delayed_observe_callback, NULL);


    while(1) {
      int r = 0;
#if MCU_LOW_POWER
    LP_interrupt_from_radio=0;
#endif /*MCU_LOW_POWER*/
      do {
        r = process_run();
      } while(r > 0);
#if MCU_LOW_POWER
#  if RADIO_USES_CONTIKIMAC
    if (!contikimac_CCA_in_progrss){
    	for (int k=0;k<CONSECUTIVE_SLEEPS; k++) {
#    if LP_PERIPHERAL_IN_SLEEP
    		from_sleep = 1;
#    endif /*LP_PERIPHERAL_IN_SLEEP*/
    	    LP_enter_sleep_mode();
    	    LP_exit_sleep_mode();
    	}
    	contikimac_CCA_in_progrss = 1;
    }
#  else /*!RADIO_USES_CONTIKIMAC*/
#    if LP_PERIPHERAL_IN_SLEEP
    from_sleep = 1;
#    endif /*LP_PERIPHERAL_IN_SLEEP*/
    LP_enter_sleep_mode();
    LP_exit_sleep_mode();
#  endif /*RADIO_USES_CONTIKIMAC (and MCU_LOW_POWER) */
#endif /*MCU_LOW_POWER*/
    }
}
/*----------------------------------------------------------------------------*/
static void _print_fw_info(void)
{
  /*Compiler, HAL and firmware info:*/
  printf("\t(HAL %ld.%ld.%ld_%ld)\r\n"
	       "\tCompiled %s %s"
#if defined (__IAR_SYSTEMS_ICC__)
	           " (IAR)\r\n\n",
#elif defined (__CC_ARM)
	           " (KEIL)\r\n\n",
#elif defined (__GNUC__)
	           " (openstm32)\r\n\n",
#endif
   HAL_GetHalVersion() >>24,
   (HAL_GetHalVersion() >>16)&0xFF,
   (HAL_GetHalVersion() >> 8)&0xFF,
   HAL_GetHalVersion()      &0xFF,
   __DATE__,__TIME__);
}
/*----------------------------------------------------------------------------*/

/**
  * @}
  */

/**
  * @}
  */

/************************ (C) COPYRIGHT STMicroelectronics *****END OF FILE****/
