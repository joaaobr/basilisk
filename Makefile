SRC_DIR=src
BIN_DIR=bin

OBJECTS = $(BIN_DIR)/loader.o $(BIN_DIR)/kmain.o $(BIN_DIR)/io.o $(BIN_DIR)/framebuffer.o $(BIN_DIR)/serial_port.o \
		  $(BIN_DIR)/segmentation.o $(BIN_DIR)/gdt.o $(BIN_DIR)/keyboard.o $(BIN_DIR)/interrupt_handler.o \
		  $(BIN_DIR)/idt.o $(BIN_DIR)/interrupts.o $(BIN_DIR)/pic.o

CFLAGS = -m32 -nostdlib -nostdinc -fno-builtin -fno-stack-protector \
             -nostartfiles -nodefaultlibs -Wall -Wextra -Werror -c
LDFLAGS = -T $(SRC_DIR)/link.ld -melf_i386
AS = nasm
ASFLAGS = -f elf
CC = gcc

all:
	$(CC) $(CFLAGS) $(SRC_DIR)/kmain.c -o $(BIN_DIR)/kmain.o
	$(CC) $(CFLAGS) $(SRC_DIR)/framebuffer.c -o $(BIN_DIR)/framebuffer.o
	$(CC) $(CFLAGS) $(SRC_DIR)/serial_port.c -o $(BIN_DIR)/serial_port.o
	$(CC) $(CFLAGS) $(SRC_DIR)/segmentation.c -o $(BIN_DIR)/segmentation.o
	$(CC) $(CFLAGS) $(SRC_DIR)/keyboard.c -o $(BIN_DIR)/keyboard.o
	$(CC) $(CFLAGS) $(SRC_DIR)/interrupts.c -o $(BIN_DIR)/interrupts.o
	$(CC) $(CFLAGS) $(SRC_DIR)/pic.c -o $(BIN_DIR)/pic.o

	$(AS) $(ASFLAGS) $(SRC_DIR)/loader.s -o $(BIN_DIR)/loader.o
	$(AS) $(ASFLAGS) $(SRC_DIR)/io.s -o $(BIN_DIR)/io.o
	$(AS) $(ASFLAGS) $(SRC_DIR)/gdt.s -o $(BIN_DIR)/gdt.o
	$(AS) $(ASFLAGS) $(SRC_DIR)/interrupt_handler.s -o $(BIN_DIR)/interrupt_handler.o
	$(AS) $(ASFLAGS) $(SRC_DIR)/idt.s -o $(BIN_DIR)/idt.o


	$(AS) -f bin iso_root/modules/program.s -o iso_root/modules/program

	ld $(LDFLAGS) $(OBJECTS) -o kernel.elf

	cp kernel.elf iso_root/

	grub-mkrescue -o sistema.iso iso_root

run:
	qemu-system-x86_64 -serial file:serial.log -cdrom sistema.iso -monitor stdio -kernel iso_root/kernel.elf -initrd iso_root/modules/program