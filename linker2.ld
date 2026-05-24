
SECTIONS {
	. = 0x00007C00;
	.bootloader : {
		FILL(0x00)
		bootloader.o(.text)
		. = 0x7C00 + 510;
		SHORT(0xAA55)
	}
	. = 0x00007E00;
	.setup : {
		setup.o(.text)
	}
}

