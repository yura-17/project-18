
assembler = nasm
linker    = ld

asmflags  = -f elf32
ldflags   = -m elf_i386 -T linker2.ld

load: link
	objcopy -O binary system.elf system.bin
	dd if="/dev/zero" of="xviii.bin"\
		bs=512 count=20160 conv=notrunc
	dd if="system.bin" of="xviii.bin"\
		bs=$(shell wc -c < system.bin ) conv=notrunc
	qemu-img convert -f raw -O qcow2 xviii.bin xviii.qcow2
	rm ../storage/shared/projects/project_xviii -r -f
	cp ../project_xviii -r -f ../storage/shared/projects

link: assemble
	$(linker) $(ldflags) bootloader.o setup.o -o system.elf
	rm *.o

assemble:
	$(assembler) $(asmflags) src/bootloader/bootloader.asm\
		-o ./bootloader.o
	$(assembler) $(asmflags) src/bootloader/setup.asm\
		-o ./setup.o



