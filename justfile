alias b := build

build_directory := 'build'

build:
	mkdir -p {{build_directory}}
	arm-none-eabi-as -mcpu=cortex-m33 -o {{build_directory}}/minimal.o minimal.S
	arm-none-eabi-ld -T minimal.ld -o {{build_directory}}/minimal.elf {{build_directory}}/minimal.o