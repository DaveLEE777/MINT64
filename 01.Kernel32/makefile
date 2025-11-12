all: Kernel32.bin

Kernel32.bin: Source/EntryPoint.asm
	nasm -f bin -o $@ $<

clean:
	rm -f Kernel32.bin
