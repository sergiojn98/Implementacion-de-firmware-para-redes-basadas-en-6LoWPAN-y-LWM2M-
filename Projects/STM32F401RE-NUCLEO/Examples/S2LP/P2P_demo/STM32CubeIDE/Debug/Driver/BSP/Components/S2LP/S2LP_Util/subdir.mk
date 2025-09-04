################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (12.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Drivers/BSP/Components/S2LP/S2LP_Util/Src/S2LP_Util.c 

OBJS += \
./Driver/BSP/Components/S2LP/S2LP_Util/S2LP_Util.o 

C_DEPS += \
./Driver/BSP/Components/S2LP/S2LP_Util/S2LP_Util.d 


# Each subdirectory must supply rules for building sources it contributes
Driver/BSP/Components/S2LP/S2LP_Util/S2LP_Util.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Drivers/BSP/Components/S2LP/S2LP_Util/Src/S2LP_Util.c Driver/BSP/Components/S2LP/S2LP_Util/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_S2_LP_DEFAULT -DUSE_STM32F4XX_NUCLEO -DS2LP_SUPPORT -DUSE_HAL_DRIVER -DX_NUCLEO_S2868A1 -DUSE_SYSTICK_DELAY -DSTM32F4 -DSTM32F401xE -DUSE_STDPERIPH_DRIVER -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Driver/BSP/Components/S2LP/S2LP_Util/S2LP_Util.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Driver-2f-BSP-2f-Components-2f-S2LP-2f-S2LP_Util

clean-Driver-2f-BSP-2f-Components-2f-S2LP-2f-S2LP_Util:
	-$(RM) ./Driver/BSP/Components/S2LP/S2LP_Util/S2LP_Util.cyclo ./Driver/BSP/Components/S2LP/S2LP_Util/S2LP_Util.d ./Driver/BSP/Components/S2LP/S2LP_Util/S2LP_Util.o ./Driver/BSP/Components/S2LP/S2LP_Util/S2LP_Util.su

.PHONY: clean-Driver-2f-BSP-2f-Components-2f-S2LP-2f-S2LP_Util

