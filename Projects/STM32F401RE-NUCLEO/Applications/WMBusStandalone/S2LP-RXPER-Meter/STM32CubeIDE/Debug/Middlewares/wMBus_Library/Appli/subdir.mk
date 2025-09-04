################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (12.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Middlewares/ST/WMBUS_Library_2013/AES_Encr/src/aes.c \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Middlewares/ST/WMBUS_Library_2013/AES_Encr/src/wmbus_cbc.c 

OBJS += \
./Middlewares/wMBus_Library/Appli/aes.o \
./Middlewares/wMBus_Library/Appli/wmbus_cbc.o 

C_DEPS += \
./Middlewares/wMBus_Library/Appli/aes.d \
./Middlewares/wMBus_Library/Appli/wmbus_cbc.d 


# Each subdirectory must supply rules for building sources it contributes
Middlewares/wMBus_Library/Appli/aes.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Middlewares/ST/WMBUS_Library_2013/AES_Encr/src/aes.c Middlewares/wMBus_Library/Appli/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DUSE_S2_LP_DEFAULT -DUSE_WMBUS -DUSE_STM32F4XX_NUCLEO -DUSE_HAL_DRIVER -DDEVICE_TYPE_METER -DUSE_SYSTICK_DELAY -DNO_EEPROM -DSTM32F4 -DSTM32F401xE -DENABLE_VCOM -DDEBUG -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013 -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/phy/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/link/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/AES_Encr/inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Middlewares/wMBus_Library/Appli/aes.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"
Middlewares/wMBus_Library/Appli/wmbus_cbc.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Middlewares/ST/WMBUS_Library_2013/AES_Encr/src/wmbus_cbc.c Middlewares/wMBus_Library/Appli/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DUSE_S2_LP_DEFAULT -DUSE_WMBUS -DUSE_STM32F4XX_NUCLEO -DUSE_HAL_DRIVER -DDEVICE_TYPE_METER -DUSE_SYSTICK_DELAY -DNO_EEPROM -DSTM32F4 -DSTM32F401xE -DENABLE_VCOM -DDEBUG -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013 -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/phy/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/link/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/AES_Encr/inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Middlewares/wMBus_Library/Appli/wmbus_cbc.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Middlewares-2f-wMBus_Library-2f-Appli

clean-Middlewares-2f-wMBus_Library-2f-Appli:
	-$(RM) ./Middlewares/wMBus_Library/Appli/aes.cyclo ./Middlewares/wMBus_Library/Appli/aes.d ./Middlewares/wMBus_Library/Appli/aes.o ./Middlewares/wMBus_Library/Appli/aes.su ./Middlewares/wMBus_Library/Appli/wmbus_cbc.cyclo ./Middlewares/wMBus_Library/Appli/wmbus_cbc.d ./Middlewares/wMBus_Library/Appli/wmbus_cbc.o ./Middlewares/wMBus_Library/Appli/wmbus_cbc.su

.PHONY: clean-Middlewares-2f-wMBus_Library-2f-Appli

