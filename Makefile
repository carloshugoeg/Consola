# Makefile para primo.asm (NASM, Linux x86)

ASM      = nasm
ASMFLAGS = -f elf32
LD       = ld
LDFLAGS  = -m elf_i386
TARGET   = primo
SRC      = primo.asm

.PHONY: all clean run

all: $(TARGET)

$(TARGET): $(SRC)
	$(ASM) $(ASMFLAGS) -o $(TARGET).o $(SRC)
	$(LD) $(LDFLAGS) -o $(TARGET) $(TARGET).o

run: $(TARGET)
	./$(TARGET)

clean:
	rm -f $(TARGET) $(TARGET).o
