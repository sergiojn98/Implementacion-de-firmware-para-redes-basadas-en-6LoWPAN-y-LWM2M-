################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (12.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Drivers/BSP/STM32F4xx-Nucleo/stm32f4xx_nucleo.c 

OBJS += \
./Driver/BSP/STM32F4xx-Nucleo/stm32f4xx_nucleo.o 

C_DEPS += \
./Driver/BSP/STM32F4xx-Nucleo/stm32f4xx_nucleo.d 


# Each subdirectory must supply rules for building sources it contributes
Driver/BSP/STM32F4xx-Nucleo/stm32f4xx_nucleo.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Drivers/BSP/STM32F4xx-Nucleo/stm32f4xx_nucleo.c Driver/BSP/STM32F4xx-Nucleo/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_S2_LP_DEFAULT -DUSE_STM32F4XX_NUCLEO -DS2LP_SUPPORT -DUSE_HAL_DRIVER -DX_NUCLEO_S2868A1 -DUSE_SYSTICK_DELAY -DSTM32F4 -DSTM32F401xE -DUSE_STDPERIPH_DRIVER -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Driver/BSP/STM32F4xx-Nucleo/stm32f4xx_nucleo.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Driver-2f-BSP-2f-STM32F4xx-2d-Nucleo

clean-Driver-2f-BSP-2f-STM32F4xx-2d-Nucleo:
	-$(RM) ./Driver/BSP/STM32F4xx-Nucleo/stm32f4xx_nucleo.cyclo ./Driver/BSP/STM32F4xx-Nucleo/stm32f4xx_nucleo.d ./Driver/BSP/STM32F4xx-Nucleo/stm32f4xx_nucleo.o ./Driver/BSP/STM32F4xx-Nucleo/stm32f4xx_nucleo.su

.PHONY: clean-Driver-2f-BSP-2f-STM32F4xx-2d-Nucleo

