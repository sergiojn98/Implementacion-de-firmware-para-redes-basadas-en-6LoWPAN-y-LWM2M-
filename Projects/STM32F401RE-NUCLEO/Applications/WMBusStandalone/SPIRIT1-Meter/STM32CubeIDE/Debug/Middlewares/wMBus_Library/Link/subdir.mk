################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (12.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Middlewares/ST/WMBUS_Library_2013/link/src/wmbus_crc.c \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Middlewares/ST/WMBUS_Library_2013/link/src/wmbus_linkcommand.c 

OBJS += \
./Middlewares/wMBus_Library/Link/wmbus_crc.o \
./Middlewares/wMBus_Library/Link/wmbus_linkcommand.o 

C_DEPS += \
./Middlewares/wMBus_Library/Link/wmbus_crc.d \
./Middlewares/wMBus_Library/Link/wmbus_linkcommand.d 


# Each subdirectory must supply rules for building sources it contributes
Middlewares/wMBus_Library/Link/wmbus_crc.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Middlewares/ST/WMBUS_Library_2013/link/src/wmbus_crc.c Middlewares/wMBus_Library/Link/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_WMBUS -DUSE_STM32F4XX_NUCLEO -DUSE_HAL_DRIVER -DX_NUCLEO_IDS01A4 -DNO_EEPROM -DSPIRIT1_ST_SHIELD -DSTM32F4 -DSTM32F401xE -DUSE_SPIRIT1_DEFAULT -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/BSP/X-NUCLEO-IDS01Ax/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/spirit1/SPIRIT1_Library/Inc -I../../../../../../../Drivers/BSP/Components/spirit1/SPIRIT1_Util/Inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013 -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/phy/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/link/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/AES_Encr/inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Middlewares/wMBus_Library/Link/wmbus_crc.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"
Middlewares/wMBus_Library/Link/wmbus_linkcommand.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Middlewares/ST/WMBUS_Library_2013/link/src/wmbus_linkcommand.c Middlewares/wMBus_Library/Link/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_WMBUS -DUSE_STM32F4XX_NUCLEO -DUSE_HAL_DRIVER -DX_NUCLEO_IDS01A4 -DNO_EEPROM -DSPIRIT1_ST_SHIELD -DSTM32F4 -DSTM32F401xE -DUSE_SPIRIT1_DEFAULT -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/BSP/X-NUCLEO-IDS01Ax/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/spirit1/SPIRIT1_Library/Inc -I../../../../../../../Drivers/BSP/Components/spirit1/SPIRIT1_Util/Inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013 -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/phy/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/link/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/AES_Encr/inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Middlewares/wMBus_Library/Link/wmbus_linkcommand.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Middlewares-2f-wMBus_Library-2f-Link

clean-Middlewares-2f-wMBus_Library-2f-Link:
	-$(RM) ./Middlewares/wMBus_Library/Link/wmbus_crc.cyclo ./Middlewares/wMBus_Library/Link/wmbus_crc.d ./Middlewares/wMBus_Library/Link/wmbus_crc.o ./Middlewares/wMBus_Library/Link/wmbus_crc.su ./Middlewares/wMBus_Library/Link/wmbus_linkcommand.cyclo ./Middlewares/wMBus_Library/Link/wmbus_linkcommand.d ./Middlewares/wMBus_Library/Link/wmbus_linkcommand.o ./Middlewares/wMBus_Library/Link/wmbus_linkcommand.su

.PHONY: clean-Middlewares-2f-wMBus_Library-2f-Link

