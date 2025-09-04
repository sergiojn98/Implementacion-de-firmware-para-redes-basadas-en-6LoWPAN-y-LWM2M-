################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (12.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Projects/STM32F401RE-NUCLEO/Applications/WMBusStandalone/S2LP-RXPER-Meter/Src/cmd_crc.c \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Projects/STM32F401RE-NUCLEO/Applications/WMBusStandalone/S2LP-RXPER-Meter/Src/command.c \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Projects/STM32F401RE-NUCLEO/Applications/WMBusStandalone/S2LP-RXPER-Meter/Src/fifo.c \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Projects/STM32F401RE-NUCLEO/Applications/WMBusStandalone/S2LP-RXPER-Meter/Src/uart.c \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Projects/STM32F401RE-NUCLEO/Applications/WMBusStandalone/S2LP-RXPER-Meter/Src/user_appli.c 

OBJS += \
./Application/Command/cmd_crc.o \
./Application/Command/command.o \
./Application/Command/fifo.o \
./Application/Command/uart.o \
./Application/Command/user_appli.o 

C_DEPS += \
./Application/Command/cmd_crc.d \
./Application/Command/command.d \
./Application/Command/fifo.d \
./Application/Command/uart.d \
./Application/Command/user_appli.d 


# Each subdirectory must supply rules for building sources it contributes
Application/Command/cmd_crc.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Projects/STM32F401RE-NUCLEO/Applications/WMBusStandalone/S2LP-RXPER-Meter/Src/cmd_crc.c Application/Command/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DUSE_S2_LP_DEFAULT -DUSE_WMBUS -DUSE_STM32F4XX_NUCLEO -DUSE_HAL_DRIVER -DDEVICE_TYPE_METER -DUSE_SYSTICK_DELAY -DNO_EEPROM -DSTM32F4 -DSTM32F401xE -DENABLE_VCOM -DDEBUG -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013 -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/phy/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/link/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/AES_Encr/inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Application/Command/cmd_crc.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"
Application/Command/command.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Projects/STM32F401RE-NUCLEO/Applications/WMBusStandalone/S2LP-RXPER-Meter/Src/command.c Application/Command/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DUSE_S2_LP_DEFAULT -DUSE_WMBUS -DUSE_STM32F4XX_NUCLEO -DUSE_HAL_DRIVER -DDEVICE_TYPE_METER -DUSE_SYSTICK_DELAY -DNO_EEPROM -DSTM32F4 -DSTM32F401xE -DENABLE_VCOM -DDEBUG -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013 -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/phy/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/link/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/AES_Encr/inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Application/Command/command.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"
Application/Command/fifo.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Projects/STM32F401RE-NUCLEO/Applications/WMBusStandalone/S2LP-RXPER-Meter/Src/fifo.c Application/Command/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DUSE_S2_LP_DEFAULT -DUSE_WMBUS -DUSE_STM32F4XX_NUCLEO -DUSE_HAL_DRIVER -DDEVICE_TYPE_METER -DUSE_SYSTICK_DELAY -DNO_EEPROM -DSTM32F4 -DSTM32F401xE -DENABLE_VCOM -DDEBUG -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013 -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/phy/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/link/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/AES_Encr/inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Application/Command/fifo.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"
Application/Command/uart.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Projects/STM32F401RE-NUCLEO/Applications/WMBusStandalone/S2LP-RXPER-Meter/Src/uart.c Application/Command/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DUSE_S2_LP_DEFAULT -DUSE_WMBUS -DUSE_STM32F4XX_NUCLEO -DUSE_HAL_DRIVER -DDEVICE_TYPE_METER -DUSE_SYSTICK_DELAY -DNO_EEPROM -DSTM32F4 -DSTM32F401xE -DENABLE_VCOM -DDEBUG -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013 -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/phy/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/link/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/AES_Encr/inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Application/Command/uart.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"
Application/Command/user_appli.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Projects/STM32F401RE-NUCLEO/Applications/WMBusStandalone/S2LP-RXPER-Meter/Src/user_appli.c Application/Command/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DUSE_S2_LP_DEFAULT -DUSE_WMBUS -DUSE_STM32F4XX_NUCLEO -DUSE_HAL_DRIVER -DDEVICE_TYPE_METER -DUSE_SYSTICK_DELAY -DNO_EEPROM -DSTM32F4 -DSTM32F401xE -DENABLE_VCOM -DDEBUG -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013 -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/phy/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/link/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/AES_Encr/inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Application/Command/user_appli.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Application-2f-Command

clean-Application-2f-Command:
	-$(RM) ./Application/Command/cmd_crc.cyclo ./Application/Command/cmd_crc.d ./Application/Command/cmd_crc.o ./Application/Command/cmd_crc.su ./Application/Command/command.cyclo ./Application/Command/command.d ./Application/Command/command.o ./Application/Command/command.su ./Application/Command/fifo.cyclo ./Application/Command/fifo.d ./Application/Command/fifo.o ./Application/Command/fifo.su ./Application/Command/uart.cyclo ./Application/Command/uart.d ./Application/Command/uart.o ./Application/Command/uart.su ./Application/Command/user_appli.cyclo ./Application/Command/user_appli.d ./Application/Command/user_appli.o ./Application/Command/user_appli.su

.PHONY: clean-Application-2f-Command

