################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (12.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Application/User/Src/syscalls.c \
../Application/User/Src/sysmem.c 

OBJS += \
./Application/User/Src/syscalls.o \
./Application/User/Src/sysmem.o 

C_DEPS += \
./Application/User/Src/syscalls.d \
./Application/User/Src/sysmem.d 


# Each subdirectory must supply rules for building sources it contributes
Application/User/Src/%.o Application/User/Src/%.su Application/User/Src/%.cyclo: ../Application/User/Src/%.c Application/User/Src/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DUSE_S2_LP_DEFAULT -DUSE_WMBUS -DUSE_STM32F4XX_NUCLEO -DUSE_HAL_DRIVER -DDEVICE_TYPE_METER -DUSE_SYSTICK_DELAY -DNO_EEPROM -DSTM32F4 -DSTM32F401xE -DENABLE_VCOM -DDEBUG -c -I../../Inc -I../../../../../../../Drivers/CMSIS/Include -I../../../../../../../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc -I../../../../../../../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../../../../../../../Drivers/BSP/X-NUCLEO-S2868A1/Inc -I../../../../../../../Drivers/BSP/STM32F4xx-Nucleo -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Library/Inc -I../../../../../../../Drivers/BSP/Components/S2LP/S2LP_Util/Inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013 -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/phy/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/link/inc -I../../../../../../../Middlewares/ST/WMBUS_Library_2013/AES_Encr/inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Application-2f-User-2f-Src

clean-Application-2f-User-2f-Src:
	-$(RM) ./Application/User/Src/syscalls.cyclo ./Application/User/Src/syscalls.d ./Application/User/Src/syscalls.o ./Application/User/Src/syscalls.su ./Application/User/Src/sysmem.cyclo ./Application/User/Src/sysmem.d ./Application/User/Src/sysmem.o ./Application/User/Src/sysmem.su

.PHONY: clean-Application-2f-User-2f-Src

