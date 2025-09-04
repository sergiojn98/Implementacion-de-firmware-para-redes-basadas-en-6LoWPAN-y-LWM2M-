################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (12.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Drivers/BSP/X-NUCLEO-IDS01Ax/Src/radio_gpio.c \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Drivers/BSP/X-NUCLEO-IDS01Ax/Src/radio_shield_config.c \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Drivers/BSP/X-NUCLEO-IDS01Ax/Src/radio_spi.c 

OBJS += \
./Drivers/BSP/X-NUCLEO-IDS01Ax/radio_gpio.o \
./Drivers/BSP/X-NUCLEO-IDS01Ax/radio_shield_config.o \
./Drivers/BSP/X-NUCLEO-IDS01Ax/radio_spi.o 

C_DEPS += \
./Drivers/BSP/X-NUCLEO-IDS01Ax/radio_gpio.d \
./Drivers/BSP/X-NUCLEO-IDS01Ax/radio_shield_config.d \
./Drivers/BSP/X-NUCLEO-IDS01Ax/radio_spi.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/BSP/X-NUCLEO-IDS01Ax/radio_gpio.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Drivers/BSP/X-NUCLEO-IDS01Ax/Src/radio_gpio.c Drivers/BSP/X-NUCLEO-IDS01Ax/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_WMBUS -DUSE_STM32F4XX_NUCLEO -DUSE_HAL_DRIVER -DX_NUCLEO_IDS01A4 -DNO_EEPROM -DSPIRIT1_ST_SHIELD -DSTM32F4 -DSTM32F401xE -DUSE_SPIRIT1_DEFAULT -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/BSP/X-NUCLEO-IDS01Ax/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/spirit1/SPIRIT1_Library/Inc -I../../../../../../../Drivers/BSP/Components/spirit1/SPIRIT1_Util/Inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013 -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/phy/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/link/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/AES_Encr/inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Drivers/BSP/X-NUCLEO-IDS01Ax/radio_gpio.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"
Drivers/BSP/X-NUCLEO-IDS01Ax/radio_shield_config.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Drivers/BSP/X-NUCLEO-IDS01Ax/Src/radio_shield_config.c Drivers/BSP/X-NUCLEO-IDS01Ax/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_WMBUS -DUSE_STM32F4XX_NUCLEO -DUSE_HAL_DRIVER -DX_NUCLEO_IDS01A4 -DNO_EEPROM -DSPIRIT1_ST_SHIELD -DSTM32F4 -DSTM32F401xE -DUSE_SPIRIT1_DEFAULT -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/BSP/X-NUCLEO-IDS01Ax/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/spirit1/SPIRIT1_Library/Inc -I../../../../../../../Drivers/BSP/Components/spirit1/SPIRIT1_Util/Inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013 -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/phy/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/link/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/AES_Encr/inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Drivers/BSP/X-NUCLEO-IDS01Ax/radio_shield_config.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"
Drivers/BSP/X-NUCLEO-IDS01Ax/radio_spi.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Drivers/BSP/X-NUCLEO-IDS01Ax/Src/radio_spi.c Drivers/BSP/X-NUCLEO-IDS01Ax/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_WMBUS -DUSE_STM32F4XX_NUCLEO -DUSE_HAL_DRIVER -DX_NUCLEO_IDS01A4 -DNO_EEPROM -DSPIRIT1_ST_SHIELD -DSTM32F4 -DSTM32F401xE -DUSE_SPIRIT1_DEFAULT -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/BSP/X-NUCLEO-IDS01Ax/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/spirit1/SPIRIT1_Library/Inc -I../../../../../../../Drivers/BSP/Components/spirit1/SPIRIT1_Util/Inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013 -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/phy/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/link/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/AES_Encr/inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Drivers/BSP/X-NUCLEO-IDS01Ax/radio_spi.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-BSP-2f-X-2d-NUCLEO-2d-IDS01Ax

clean-Drivers-2f-BSP-2f-X-2d-NUCLEO-2d-IDS01Ax:
	-$(RM) ./Drivers/BSP/X-NUCLEO-IDS01Ax/radio_gpio.cyclo ./Drivers/BSP/X-NUCLEO-IDS01Ax/radio_gpio.d ./Drivers/BSP/X-NUCLEO-IDS01Ax/radio_gpio.o ./Drivers/BSP/X-NUCLEO-IDS01Ax/radio_gpio.su ./Drivers/BSP/X-NUCLEO-IDS01Ax/radio_shield_config.cyclo ./Drivers/BSP/X-NUCLEO-IDS01Ax/radio_shield_config.d ./Drivers/BSP/X-NUCLEO-IDS01Ax/radio_shield_config.o ./Drivers/BSP/X-NUCLEO-IDS01Ax/radio_shield_config.su ./Drivers/BSP/X-NUCLEO-IDS01Ax/radio_spi.cyclo ./Drivers/BSP/X-NUCLEO-IDS01Ax/radio_spi.d ./Drivers/BSP/X-NUCLEO-IDS01Ax/radio_spi.o ./Drivers/BSP/X-NUCLEO-IDS01Ax/radio_spi.su

.PHONY: clean-Drivers-2f-BSP-2f-X-2d-NUCLEO-2d-IDS01Ax

