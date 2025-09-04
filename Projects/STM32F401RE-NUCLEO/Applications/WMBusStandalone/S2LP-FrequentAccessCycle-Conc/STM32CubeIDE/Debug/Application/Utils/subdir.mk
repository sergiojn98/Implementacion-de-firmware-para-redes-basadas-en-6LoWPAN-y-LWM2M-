################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (12.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Middlewares/ST/WMBUS_Library_2013/wmbus_datarecord_utils.c \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Middlewares/ST/WMBUS_Library_2013/wmbus_transport_utils.c 

OBJS += \
./Application/Utils/wmbus_datarecord_utils.o \
./Application/Utils/wmbus_transport_utils.o 

C_DEPS += \
./Application/Utils/wmbus_datarecord_utils.d \
./Application/Utils/wmbus_transport_utils.d 


# Each subdirectory must supply rules for building sources it contributes
Application/Utils/wmbus_datarecord_utils.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Middlewares/ST/WMBUS_Library_2013/wmbus_datarecord_utils.c Application/Utils/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DUSE_S2_LP_DEFAULT -DUSE_WMBUS -DUSE_STM32F4XX_NUCLEO -DUSE_HAL_DRIVER -DUSE_SYSTICK_DELAY -DNO_EEPROM -DSTM32F4 -DSTM32F401xE -DENABLE_VCOM -DDEBUG -DDEVICE_TYPE_OTHER -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013 -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/phy/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/link/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/AES_Encr/inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Application/Utils/wmbus_datarecord_utils.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"
Application/Utils/wmbus_transport_utils.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Middlewares/ST/WMBUS_Library_2013/wmbus_transport_utils.c Application/Utils/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DUSE_S2_LP_DEFAULT -DUSE_WMBUS -DUSE_STM32F4XX_NUCLEO -DUSE_HAL_DRIVER -DUSE_SYSTICK_DELAY -DNO_EEPROM -DSTM32F4 -DSTM32F401xE -DENABLE_VCOM -DDEBUG -DDEVICE_TYPE_OTHER -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013 -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/phy/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/link/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/AES_Encr/inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Application/Utils/wmbus_transport_utils.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Application-2f-Utils

clean-Application-2f-Utils:
	-$(RM) ./Application/Utils/wmbus_datarecord_utils.cyclo ./Application/Utils/wmbus_datarecord_utils.d ./Application/Utils/wmbus_datarecord_utils.o ./Application/Utils/wmbus_datarecord_utils.su ./Application/Utils/wmbus_transport_utils.cyclo ./Application/Utils/wmbus_transport_utils.d ./Application/Utils/wmbus_transport_utils.o ./Application/Utils/wmbus_transport_utils.su

.PHONY: clean-Application-2f-Utils

