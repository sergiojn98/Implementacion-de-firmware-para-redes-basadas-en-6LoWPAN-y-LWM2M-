################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (12.3.rel1)
################################################################################

-include ../makefile.init

RM := rm -rf

# All of the sources participating in the build are defined here
-include sources.mk
-include Middlewares/wMBus_Library/Link/subdir.mk
-include Middlewares/wMBus_Library/Appli/subdir.mk
-include Drivers/STM32F4xx_HAL_Driver/subdir.mk
-include Drivers/CMSIS/subdir.mk
-include Drivers/BSP/X-NUCLEO-IDS01Ax/subdir.mk
-include Drivers/BSP/STM32F4xx-Nucleo/subdir.mk
-include Drivers/BSP/Component/spirit1/SPIRIT1_Util/subdir.mk
-include Drivers/BSP/Component/spirit1/SPIRIT1_Library/subdir.mk
-include Application/User/subdir.mk
-include Application/Startup/subdir.mk
-include objects.mk

ifneq ($(MAKECMDGOALS),clean)
ifneq ($(strip $(S_DEPS)),)
-include $(S_DEPS)
endif
ifneq ($(strip $(S_UPPER_DEPS)),)
-include $(S_UPPER_DEPS)
endif
ifneq ($(strip $(C_DEPS)),)
-include $(C_DEPS)
endif
endif

-include ../makefile.defs

OPTIONAL_TOOL_DEPS := \
$(wildcard ../makefile.defs) \
$(wildcard ../makefile.init) \
$(wildcard ../makefile.targets) \


BUILD_ARTIFACT_NAME := SPIRIT1-Meter
BUILD_ARTIFACT_EXTENSION := elf
BUILD_ARTIFACT_PREFIX :=
BUILD_ARTIFACT := $(BUILD_ARTIFACT_PREFIX)$(BUILD_ARTIFACT_NAME)$(if $(BUILD_ARTIFACT_EXTENSION),.$(BUILD_ARTIFACT_EXTENSION),)

# Add inputs and outputs from these tool invocations to the build variables 
EXECUTABLES += \
SPIRIT1-Meter.elf \

MAP_FILES += \
SPIRIT1-Meter.map \

SIZE_OUTPUT += \
default.size.stdout \

OBJDUMP_LIST += \
SPIRIT1-Meter.list \


# All Target
all: main-build

# Main-build Target
main-build: SPIRIT1-Meter.elf secondary-outputs

# Tool invocations
SPIRIT1-Meter.elf SPIRIT1-Meter.map: $(OBJS) $(USER_OBJS) /Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Projects/STM32F401RE-NUCLEO/Applications/WMBusStandalone/SPIRIT1-Meter/STM32CubeIDE/STM32F401RETX_FLASH.ld makefile objects.list $(OPTIONAL_TOOL_DEPS)
	arm-none-eabi-gcc -o "SPIRIT1-Meter.elf" @"objects.list" $(USER_OBJS) $(LIBS) -mcpu=cortex-m4 -T"/Users/sergiojimenezsanchez/Desktop/prueba/STM32CubeExpansion_SUBG1_V3.3.0(1)/Projects/STM32F401RE-NUCLEO/Applications/WMBusStandalone/SPIRIT1-Meter/STM32CubeIDE/STM32F401RETX_FLASH.ld" --specs=nosys.specs -Wl,-Map="SPIRIT1-Meter.map" -Wl,--gc-sections -static -L../../../../../../../Middlewares/ST/WMBUS_Library_2013/Library --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -Wl,--start-group -lc -lm -Wl,--end-group
	@echo 'Finished building target: $@'
	@echo ' '

default.size.stdout: $(EXECUTABLES) makefile objects.list $(OPTIONAL_TOOL_DEPS)
	arm-none-eabi-size  $(EXECUTABLES)
	@echo 'Finished building: $@'
	@echo ' '

SPIRIT1-Meter.list: $(EXECUTABLES) makefile objects.list $(OPTIONAL_TOOL_DEPS)
	arm-none-eabi-objdump -h -S $(EXECUTABLES) > "SPIRIT1-Meter.list"
	@echo 'Finished building: $@'
	@echo ' '

# Other Targets
clean:
	-$(RM) SPIRIT1-Meter.elf SPIRIT1-Meter.list SPIRIT1-Meter.map default.size.stdout
	-@echo ' '

secondary-outputs: $(SIZE_OUTPUT) $(OBJDUMP_LIST)

fail-specified-linker-script-missing:
	@echo 'Error: Cannot find the specified linker script. Check the linker settings in the build configuration.'
	@exit 2

warn-no-linker-script-specified:
	@echo 'Warning: No linker script specified. Check the linker settings in the build configuration.'

.PHONY: all clean dependents main-build fail-specified-linker-script-missing warn-no-linker-script-specified

-include ../makefile.targets
