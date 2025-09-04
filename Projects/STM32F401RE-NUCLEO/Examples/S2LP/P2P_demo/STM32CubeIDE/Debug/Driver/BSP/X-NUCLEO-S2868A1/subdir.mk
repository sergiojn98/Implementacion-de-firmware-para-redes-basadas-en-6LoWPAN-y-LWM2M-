################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (12.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Drivers/BSP/X-NUCLEO-S2868A1/Src/radio_eeprom.c \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Drivers/BSP/X-NUCLEO-S2868A1/Src/radio_gpio.c \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Drivers/BSP/X-NUCLEO-S2868A1/Src/radio_shield_config.c \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Drivers/BSP/X-NUCLEO-S2868A1/Src/radio_spi.c \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Drivers/BSP/X-NUCLEO-S2868A1/Src/radio_timer.c 

OBJS += \
./Driver/BSP/X-NUCLEO-S2868A1/radio_eeprom.o \
./Driver/BSP/X-NUCLEO-S2868A1/radio_gpio.o \
./Driver/BSP/X-NUCLEO-S2868A1/radio_shield_config.o \
./Driver/BSP/X-NUCLEO-S2868A1/radio_spi.o \
./Driver/BSP/X-NUCLEO-S2868A1/radio_timer.o 

C_DEPS += \
./Driver/BSP/X-NUCLEO-S2868A1/radio_eeprom.d \
./Driver/BSP/X-NUCLEO-S2868A1/radio_gpio.d \
./Driver/BSP/X-NUCLEO-S2868A1/radio_shield_config.d \
./Driver/BSP/X-NUCLEO-S2868A1/radio_spi.d \
./Driver/BSP/X-NUCLEO-S2868A1/radio_timer.d 


# Each subdirectory must supply rules for building sources it contributes
Driver/BSP/X-NUCLEO-S2868A1/radio_eeprom.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Drivers/BSP/X-NUCLEO-S2868A1/Src/radio_eeprom.c Driver/BSP/X-NUCLEO-S2868A1/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_S2_LP_DEFAULT -DUSE_STM32F4XX_NUCLEO -DS2LP_SUPPORT -DUSE_HAL_DRIVER -DX_NUCLEO_S2868A1 -DUSE_SYSTICK_DELAY -DSTM32F4 -DSTM32F401xE -DUSE_STDPERIPH_DRIVER -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Driver/BSP/X-NUCLEO-S2868A1/radio_eeprom.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"
Driver/BSP/X-NUCLEO-S2868A1/radio_gpio.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Drivers/BSP/X-NUCLEO-S2868A1/Src/radio_gpio.c Driver/BSP/X-NUCLEO-S2868A1/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_S2_LP_DEFAULT -DUSE_STM32F4XX_NUCLEO -DS2LP_SUPPORT -DUSE_HAL_DRIVER -DX_NUCLEO_S2868A1 -DUSE_SYSTICK_DELAY -DSTM32F4 -DSTM32F401xE -DUSE_STDPERIPH_DRIVER -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Driver/BSP/X-NUCLEO-S2868A1/radio_gpio.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"
Driver/BSP/X-NUCLEO-S2868A1/radio_shield_config.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Drivers/BSP/X-NUCLEO-S2868A1/Src/radio_shield_config.c Driver/BSP/X-NUCLEO-S2868A1/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_S2_LP_DEFAULT -DUSE_STM32F4XX_NUCLEO -DS2LP_SUPPORT -DUSE_HAL_DRIVER -DX_NUCLEO_S2868A1 -DUSE_SYSTICK_DELAY -DSTM32F4 -DSTM32F401xE -DUSE_STDPERIPH_DRIVER -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Driver/BSP/X-NUCLEO-S2868A1/radio_shield_config.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"
Driver/BSP/X-NUCLEO-S2868A1/radio_spi.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Drivers/BSP/X-NUCLEO-S2868A1/Src/radio_spi.c Driver/BSP/X-NUCLEO-S2868A1/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_S2_LP_DEFAULT -DUSE_STM32F4XX_NUCLEO -DS2LP_SUPPORT -DUSE_HAL_DRIVER -DX_NUCLEO_S2868A1 -DUSE_SYSTICK_DELAY -DSTM32F4 -DSTM32F401xE -DUSE_STDPERIPH_DRIVER -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Driver/BSP/X-NUCLEO-S2868A1/radio_spi.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"
Driver/BSP/X-NUCLEO-S2868A1/radio_timer.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Drivers/BSP/X-NUCLEO-S2868A1/Src/radio_timer.c Driver/BSP/X-NUCLEO-S2868A1/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_S2_LP_DEFAULT -DUSE_STM32F4XX_NUCLEO -DS2LP_SUPPORT -DUSE_HAL_DRIVER -DX_NUCLEO_S2868A1 -DUSE_SYSTICK_DELAY -DSTM32F4 -DSTM32F401xE -DUSE_STDPERIPH_DRIVER -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Driver/BSP/X-NUCLEO-S2868A1/radio_timer.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Driver-2f-BSP-2f-X-2d-NUCLEO-2d-S2868A1

clean-Driver-2f-BSP-2f-X-2d-NUCLEO-2d-S2868A1:
	-$(RM) ./Driver/BSP/X-NUCLEO-S2868A1/radio_eeprom.cyclo ./Driver/BSP/X-NUCLEO-S2868A1/radio_eeprom.d ./Driver/BSP/X-NUCLEO-S2868A1/radio_eeprom.o ./Driver/BSP/X-NUCLEO-S2868A1/radio_eeprom.su ./Driver/BSP/X-NUCLEO-S2868A1/radio_gpio.cyclo ./Driver/BSP/X-NUCLEO-S2868A1/radio_gpio.d ./Driver/BSP/X-NUCLEO-S2868A1/radio_gpio.o ./Driver/BSP/X-NUCLEO-S2868A1/radio_gpio.su ./Driver/BSP/X-NUCLEO-S2868A1/radio_shield_config.cyclo ./Driver/BSP/X-NUCLEO-S2868A1/radio_shield_config.d ./Driver/BSP/X-NUCLEO-S2868A1/radio_shield_config.o ./Driver/BSP/X-NUCLEO-S2868A1/radio_shield_config.su ./Driver/BSP/X-NUCLEO-S2868A1/radio_spi.cyclo ./Driver/BSP/X-NUCLEO-S2868A1/radio_spi.d ./Driver/BSP/X-NUCLEO-S2868A1/radio_spi.o ./Driver/BSP/X-NUCLEO-S2868A1/radio_spi.su ./Driver/BSP/X-NUCLEO-S2868A1/radio_timer.cyclo ./Driver/BSP/X-NUCLEO-S2868A1/radio_timer.d ./Driver/BSP/X-NUCLEO-S2868A1/radio_timer.o ./Driver/BSP/X-NUCLEO-S2868A1/radio_timer.su

.PHONY: clean-Driver-2f-BSP-2f-X-2d-NUCLEO-2d-S2868A1

