################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (12.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Middlewares/Third_Party/Contiki/core/dev/leds.c \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Middlewares/Third_Party/Contiki/core/dev/slip.c 

OBJS += \
./Middlewares/Contiki/core/dev/leds.o \
./Middlewares/Contiki/core/dev/slip.o 

C_DEPS += \
./Middlewares/Contiki/core/dev/leds.d \
./Middlewares/Contiki/core/dev/slip.d 


# Each subdirectory must supply rules for building sources it contributes
Middlewares/Contiki/core/dev/leds.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Middlewares/Third_Party/Contiki/core/dev/leds.c Middlewares/Contiki/core/dev/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_S2_LP_DEFAULT -DUSE_STM32F4XX_NUCLEO -DIAR_ARM_CM3 -DPROJECT_CONF_H=1 -DCONTIKI=1 -DWITH_UIP -DX_NUCLEO_S2868A1 -DNETSTACK_CONF_WITH_IPV6=1 -DWEBSERVER=1 -DMCU_LOW_POWER=0 -DRADIO_LOW_POWER=0 -DSTM32F401xE -DUSE_USART2 -DWITH_ASCII -DUIP_CONF_IPV6_RPL=1 -DHSE_VALUE=84000000ul -DAUTOSTART_ENABLE=1 -DWITH_UIP6 -DUSE_HAL_DRIVER -DVECT_TAB_FLASH -DUSE_SYSTICK_DELAY -DUIP_CONF_TCP=1 -DUSE_STDPERIPH_DRIVER -DRADIO_USES_LONG_PREAMBLE=1 -c -I../../Inc -I../../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../../Drivers/CMSIS/Include -I../../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../../Middlewares/ST/Contiki_STM32_Library -I../../../../../../../../Middlewares/ST/Contiki_STM32_Library/Inc -I../../../../../../../../Middlewares/ST/Contiki_STM32_Library/dev -I../../../../../../../../Drivers/BSP/Components -I../../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -I../../../../../../../../Middlewares/Third_Party/Contiki -I../../../../../../../../Middlewares/Third_Party/Contiki/core -I../../../../../../../../Middlewares/Third_Party/Contiki/core/sys -I../../../../../../../../Middlewares/Third_Party/Contiki/core/net -I../../../../../../../../Middlewares/Third_Party/Contiki/core/dev -I../../../../../../../../Middlewares/Third_Party/Contiki/core/net/ip -I../../../../../../../../Middlewares/Third_Party/Contiki/core/net/ipv6 -I../../../../../../../../Middlewares/Third_Party/Contiki/core/net/llsec -I../../../../../../../../Middlewares/Third_Party/Contiki/core/net/rpl -I../../../../../../../../Middlewares/Third_Party/Contiki/core/lib -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Middlewares/Contiki/core/dev/leds.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"
Middlewares/Contiki/core/dev/slip.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Middlewares/Third_Party/Contiki/core/dev/slip.c Middlewares/Contiki/core/dev/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_S2_LP_DEFAULT -DUSE_STM32F4XX_NUCLEO -DIAR_ARM_CM3 -DPROJECT_CONF_H=1 -DCONTIKI=1 -DWITH_UIP -DX_NUCLEO_S2868A1 -DNETSTACK_CONF_WITH_IPV6=1 -DWEBSERVER=1 -DMCU_LOW_POWER=0 -DRADIO_LOW_POWER=0 -DSTM32F401xE -DUSE_USART2 -DWITH_ASCII -DUIP_CONF_IPV6_RPL=1 -DHSE_VALUE=84000000ul -DAUTOSTART_ENABLE=1 -DWITH_UIP6 -DUSE_HAL_DRIVER -DVECT_TAB_FLASH -DUSE_SYSTICK_DELAY -DUIP_CONF_TCP=1 -DUSE_STDPERIPH_DRIVER -DRADIO_USES_LONG_PREAMBLE=1 -c -I../../Inc -I../../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../../Drivers/CMSIS/Include -I../../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../../Middlewares/ST/Contiki_STM32_Library -I../../../../../../../../Middlewares/ST/Contiki_STM32_Library/Inc -I../../../../../../../../Middlewares/ST/Contiki_STM32_Library/dev -I../../../../../../../../Drivers/BSP/Components -I../../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -I../../../../../../../../Middlewares/Third_Party/Contiki -I../../../../../../../../Middlewares/Third_Party/Contiki/core -I../../../../../../../../Middlewares/Third_Party/Contiki/core/sys -I../../../../../../../../Middlewares/Third_Party/Contiki/core/net -I../../../../../../../../Middlewares/Third_Party/Contiki/core/dev -I../../../../../../../../Middlewares/Third_Party/Contiki/core/net/ip -I../../../../../../../../Middlewares/Third_Party/Contiki/core/net/ipv6 -I../../../../../../../../Middlewares/Third_Party/Contiki/core/net/llsec -I../../../../../../../../Middlewares/Third_Party/Contiki/core/net/rpl -I../../../../../../../../Middlewares/Third_Party/Contiki/core/lib -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Middlewares/Contiki/core/dev/slip.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Middlewares-2f-Contiki-2f-core-2f-dev

clean-Middlewares-2f-Contiki-2f-core-2f-dev:
	-$(RM) ./Middlewares/Contiki/core/dev/leds.cyclo ./Middlewares/Contiki/core/dev/leds.d ./Middlewares/Contiki/core/dev/leds.o ./Middlewares/Contiki/core/dev/leds.su ./Middlewares/Contiki/core/dev/slip.cyclo ./Middlewares/Contiki/core/dev/slip.d ./Middlewares/Contiki/core/dev/slip.o ./Middlewares/Contiki/core/dev/slip.su

.PHONY: clean-Middlewares-2f-Contiki-2f-core-2f-dev

