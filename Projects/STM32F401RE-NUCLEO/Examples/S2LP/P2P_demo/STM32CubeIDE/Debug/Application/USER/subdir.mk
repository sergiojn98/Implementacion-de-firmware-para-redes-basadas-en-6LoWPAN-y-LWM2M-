################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (12.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Projects/STM32F401RE-NUCLEO/Examples/S2LP/P2P_demo/Src/cube_hal_f4.c \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Projects/STM32F401RE-NUCLEO/Examples/S2LP/P2P_demo/Src/main.c \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Projects/STM32F401RE-NUCLEO/Examples/S2LP/P2P_demo/Src/radio_appli.c \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Projects/STM32F401RE-NUCLEO/Examples/S2LP/P2P_demo/Src/s2lp_interface.c \
/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Projects/STM32F401RE-NUCLEO/Examples/S2LP/P2P_demo/Src/stm32f4xx_it.c \
../Application/USER/syscalls.c \
../Application/USER/sysmem.c 

OBJS += \
./Application/USER/cube_hal_f4.o \
./Application/USER/main.o \
./Application/USER/radio_appli.o \
./Application/USER/s2lp_interface.o \
./Application/USER/stm32f4xx_it.o \
./Application/USER/syscalls.o \
./Application/USER/sysmem.o 

C_DEPS += \
./Application/USER/cube_hal_f4.d \
./Application/USER/main.d \
./Application/USER/radio_appli.d \
./Application/USER/s2lp_interface.d \
./Application/USER/stm32f4xx_it.d \
./Application/USER/syscalls.d \
./Application/USER/sysmem.d 


# Each subdirectory must supply rules for building sources it contributes
Application/USER/cube_hal_f4.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Projects/STM32F401RE-NUCLEO/Examples/S2LP/P2P_demo/Src/cube_hal_f4.c Application/USER/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_S2_LP_DEFAULT -DUSE_STM32F4XX_NUCLEO -DS2LP_SUPPORT -DUSE_HAL_DRIVER -DX_NUCLEO_S2868A1 -DUSE_SYSTICK_DELAY -DSTM32F4 -DSTM32F401xE -DUSE_STDPERIPH_DRIVER -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Application/USER/cube_hal_f4.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"
Application/USER/main.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Projects/STM32F401RE-NUCLEO/Examples/S2LP/P2P_demo/Src/main.c Application/USER/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_S2_LP_DEFAULT -DUSE_STM32F4XX_NUCLEO -DS2LP_SUPPORT -DUSE_HAL_DRIVER -DX_NUCLEO_S2868A1 -DUSE_SYSTICK_DELAY -DSTM32F4 -DSTM32F401xE -DUSE_STDPERIPH_DRIVER -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Application/USER/main.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"
Application/USER/radio_appli.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Projects/STM32F401RE-NUCLEO/Examples/S2LP/P2P_demo/Src/radio_appli.c Application/USER/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_S2_LP_DEFAULT -DUSE_STM32F4XX_NUCLEO -DS2LP_SUPPORT -DUSE_HAL_DRIVER -DX_NUCLEO_S2868A1 -DUSE_SYSTICK_DELAY -DSTM32F4 -DSTM32F401xE -DUSE_STDPERIPH_DRIVER -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Application/USER/radio_appli.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"
Application/USER/s2lp_interface.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Projects/STM32F401RE-NUCLEO/Examples/S2LP/P2P_demo/Src/s2lp_interface.c Application/USER/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_S2_LP_DEFAULT -DUSE_STM32F4XX_NUCLEO -DS2LP_SUPPORT -DUSE_HAL_DRIVER -DX_NUCLEO_S2868A1 -DUSE_SYSTICK_DELAY -DSTM32F4 -DSTM32F401xE -DUSE_STDPERIPH_DRIVER -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Application/USER/s2lp_interface.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"
Application/USER/stm32f4xx_it.o: /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Projects/STM32F401RE-NUCLEO/Examples/S2LP/P2P_demo/Src/stm32f4xx_it.c Application/USER/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_S2_LP_DEFAULT -DUSE_STM32F4XX_NUCLEO -DS2LP_SUPPORT -DUSE_HAL_DRIVER -DX_NUCLEO_S2868A1 -DUSE_SYSTICK_DELAY -DSTM32F4 -DSTM32F401xE -DUSE_STDPERIPH_DRIVER -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"Application/USER/stm32f4xx_it.d" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"
Application/USER/%.o Application/USER/%.su Application/USER/%.cyclo: ../Application/USER/%.c Application/USER/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_S2_LP_DEFAULT -DUSE_STM32F4XX_NUCLEO -DS2LP_SUPPORT -DUSE_HAL_DRIVER -DX_NUCLEO_S2868A1 -DUSE_SYSTICK_DELAY -DSTM32F4 -DSTM32F401xE -DUSE_STDPERIPH_DRIVER -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Application-2f-USER

clean-Application-2f-USER:
	-$(RM) ./Application/USER/cube_hal_f4.cyclo ./Application/USER/cube_hal_f4.d ./Application/USER/cube_hal_f4.o ./Application/USER/cube_hal_f4.su ./Application/USER/main.cyclo ./Application/USER/main.d ./Application/USER/main.o ./Application/USER/main.su ./Application/USER/radio_appli.cyclo ./Application/USER/radio_appli.d ./Application/USER/radio_appli.o ./Application/USER/radio_appli.su ./Application/USER/s2lp_interface.cyclo ./Application/USER/s2lp_interface.d ./Application/USER/s2lp_interface.o ./Application/USER/s2lp_interface.su ./Application/USER/stm32f4xx_it.cyclo ./Application/USER/stm32f4xx_it.d ./Application/USER/stm32f4xx_it.o ./Application/USER/stm32f4xx_it.su ./Application/USER/syscalls.cyclo ./Application/USER/syscalls.d ./Application/USER/syscalls.o ./Application/USER/syscalls.su ./Application/USER/sysmem.cyclo ./Application/USER/sysmem.d ./Application/USER/sysmem.o ./Application/USER/sysmem.su

.PHONY: clean-Application-2f-USER

