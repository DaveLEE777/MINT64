################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
ASM_SRCS += \
../00.BootLoader/BootLoader.asm 

OBJS += \
./00.BootLoader/BootLoader.o 


# Each subdirectory must supply rules for building sources it contributes
00.BootLoader/%.o: ../00.BootLoader/%.asm 00.BootLoader/subdir.mk
	@echo 'Building file: $<'
	@echo 'Invoking: GCC Assembler'
	gcc -g -c -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


clean: clean-00-2e-BootLoader

clean-00-2e-BootLoader:
	-$(RM) ./00.BootLoader/BootLoader.o

.PHONY: clean-00-2e-BootLoader

