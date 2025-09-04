################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (12.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/STM32F4xx_HAL_Driver/Src/Legacy/stm32f4xx_hal_can.c 

OBJS += \
./Drivers/STM32F4xx_HAL_Driver/Src/Legacy/stm32f4xx_hal_can.o 

C_DEPS += \
./Drivers/STM32F4xx_HAL_Driver/Src/Legacy/stm32f4xx_hal_can.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/STM32F4xx_HAL_Driver/Src/Legacy/%.o Drivers/STM32F4xx_HAL_Driver/Src/Legacy/%.su Drivers/STM32F4xx_HAL_Driver/Src/Legacy/%.cyclo: ../Drivers/STM32F4xx_HAL_Driver/Src/Legacy/%.c Drivers/STM32F4xx_HAL_Driver/Src/Legacy/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_STM32F4XX_NUCLEO -DIAR_ARM_CM3 -DPROJECT_CONF_H=1 -DCONTIKI=1 -DWITH_UIP -DX_NUCLEO_S2868A1 -DNETSTACK_CONF_WITH_IPV6=1 -DMCU_LOW_POWER=0 -DRADIO_LOW_POWER=0 -DSTM32F401xE -DUSE_USART2 -DWITH_ASCII -DHSE_VALUE=84000000ul -DUIP_CONF_IPV6_RPL=1 -DAUTOSTART_ENABLE=1 -DUSE_HAL_DRIVER -DVECT_TAB_FLASH -DUSE_SYSTICK_DELAY -DUIP_CONF_TCP=1 -DUSE_STDPERIPH_DRIVER -DRADIO_USES_LONG_PREAMBLE=0 -DWITH_UIP6=1 -c -I../../Inc -I../../../../../../../../Middlewares/Third_Party/Contiki/apps/er-coap -I../../../../../../../../Middlewares/Third_Party/Contiki/apps/rest-engine -I../../../../../../../../Middlewares/Third_Party/Contiki/apps/oma-lwm2m -I../../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../../Drivers/CMSIS/Include -I../../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../../Middlewares/ST/Contiki_STM32_Library -I../../../../../../../../Middlewares/ST/Contiki_STM32_Library/Inc -I../../../../../../../../Middlewares/ST/Contiki_STM32_Library/dev -I../../../../../../../../Drivers/BSP/Components -I../../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -I../../../../../../../../Middlewares/Third_Party/Contiki -I../../../../../../../../Middlewares/Third_Party/Contiki/core -I../../../../../../../../Middlewares/Third_Party/Contiki/core/sys -I../../../../../../../../Middlewares/Third_Party/Contiki/core/net -I../../../../../../../../Middlewares/Third_Party/Contiki/core/dev -I../../../../../../../../Middlewares/Third_Party/Contiki/core/net/ip -I../../../../../../../../Middlewares/Third_Party/Contiki/core/net/ipv6 -I../../../../../../../../Middlewares/Third_Party/Contiki/core/net/llsec -I../../../../../../../../Middlewares/Third_Party/Contiki/core/net/rpl -I../../../../../../../../Middlewares/Third_Party/Contiki/core/lib -I../../../../../../../../Middlewares/Third_Party/Contiki/apps/servreg-hack -I"/Users/sjimenez/Desktop/nuevoSInPEIOTE/STM32CubeExpansion_SUBG1_V3.3.0(1)/Middlewares/Third_Party/Contiki/apps/tinydtls" -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-STM32F4xx_HAL_Driver-2f-Src-2f-Legacy

clean-Drivers-2f-STM32F4xx_HAL_Driver-2f-Src-2f-Legacy:
	-$(RM) ./Drivers/STM32F4xx_HAL_Driver/Src/Legacy/stm32f4xx_hal_can.cyclo ./Drivers/STM32F4xx_HAL_Driver/Src/Legacy/stm32f4xx_hal_can.d ./Drivers/STM32F4xx_HAL_Driver/Src/Legacy/stm32f4xx_hal_can.o ./Drivers/STM32F4xx_HAL_Driver/Src/Legacy/stm32f4xx_hal_can.su

.PHONY: clean-Drivers-2f-STM32F4xx_HAL_Driver-2f-Src-2f-Legacy

