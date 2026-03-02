# Toolchain configuration
CC = riscv32-esp-elf-gcc
AS = riscv32-esp-elf-as
LD = riscv32-esp-elf-ld
OBJCOPY = riscv32-esp-elf-objcopy
SIZE = riscv32-esp-elf-size
ESPTOOL = esptool.py

# Target configuration
TARGET = main
MCU = esp32c3
PORT = /dev/ttyUSB0
BAUD = 460800

# Flags
CFLAGS = -march=rv32imc -mabi=ilp32 -nostdlib
ASFLAGS = -march=rv32imc -mabi=ilp32
LDFLAGS = -T linker.ld -nostdlib --gc-sections
DEBUG_FLAGS = -g -gdwarf-2
ASFLAGS += $(DEBUG_FLAGS)

# Source files
SRCS = $(TARGET).S

# Build directory
BUILD_DIR = build
.PHONY: all clean flash

all: $(BUILD_DIR)/$(TARGET).bin

$(BUILD_DIR)/$(TARGET).o: $(SRCS) | $(BUILD_DIR)
	$(AS) $(ASFLAGS) -o $@ $<
$(BUILD_DIR)/$(TARGET).elf: $(BUILD_DIR)/$(TARGET).o 
	$(LD) $(LDFLAGS) -o $@ $<
	$(SIZE) $@
$(BUILD_DIR)/$(TARGET).bin: $(BUILD_DIR)/$(TARGET).elf
	$(OBJCOPY) -O binary $< $@
$(BUILD_DIR):
	mkdir -p $@

flash: $(BUILD_DIR)/$(TARGET).bin
	$(ESPTOOL) -p $(PORT) -b $(BAUD) --before default_reset --after hard_reset \
	write_flash --flash_mode dio --flash_freq 80m --flash_size 2MB \
	0x10000 $(BUILD_DIR)/$(TARGET).bin

clean:
	rm -rf $(BUILD_DIR)