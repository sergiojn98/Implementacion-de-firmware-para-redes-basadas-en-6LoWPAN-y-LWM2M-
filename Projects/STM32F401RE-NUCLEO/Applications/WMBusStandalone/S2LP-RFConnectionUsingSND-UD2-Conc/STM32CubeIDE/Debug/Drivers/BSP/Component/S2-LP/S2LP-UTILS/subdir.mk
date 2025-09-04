################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (12.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Drivers/BSP/Components/S2LP/S2LP_Util/Src/S2LP_Util.c 

OBJS += \
./Drivers/BSP/Component/S2-LP/S2LP-UTILS/S2LP_Util.o 

C_DEPS += \
./Drivers/BSP/Component/S2-LP/S2LP-UTILS/S2LP_Util.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/BSP/Component/S2-LP/S2LP-UTILS/S2LP_Util.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Drivers/BSP/Components/S2LP/S2LP_Util/Src/S2LP_Util.c Drivers/BSP/Component/S2-LP/S2LP-UTILS/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DUSE_S2_LP_DEFAULT -DUSE_WMBUS -DUSE_STM32F4XX_NUCLEO -DUSE_HAL_DRIVER -DUSE_SYSTICK_DELAY -DNO_EEPROM -DSTM32F4 -DSTM32F401xE -DENABLE_VCOM -DDEBUG -DDEVICE_TYPE_OTHER -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013 -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/phy/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/link/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/AES_Encr/inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Drivers/BSP/Component/S2-LP/S2LP-UTILS/S2LP_Util.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-BSP-2f-Component-2f-S2-2d-LP-2f-S2LP-2d-UTILS

clean-Drivers-2f-BSP-2f-Component-2f-S2-2d-LP-2f-S2LP-2d-UTILS:
	-$(RM) ./Drivers/BSP/Component/S2-LP/S2LP-UTILS/S2LP_Util.cyclo ./Drivers/BSP/Component/S2-LP/S2LP-UTILS/S2LP_Util.d ./Drivers/BSP/Component/S2-LP/S2LP-UTILS/S2LP_Util.o ./Drivers/BSP/Component/S2-LP/S2LP-UTILS/S2LP_Util.su

.PHONY: clean-Drivers-2f-BSP-2f-Component-2f-S2-2d-LP-2f-S2LP-2d-UTILS

