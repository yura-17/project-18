bits 16

start:
  mov bx, 0
  mov es, bx
  mov bx, 0x7E00
  mov ax, 0x0202
  mov cx, 0x0002
  xor dh, dh
  int 0x13

  mov ax, 0x4F02
  mov bx, 0x4112
  int 0x10
  
  cli
  lgdt [gdt_desc]

  mov eax, cr0
  or eax, 1
  mov cr0, eax

  jmp 0x08:idiot_mode
  
gdt_start:
  dq 0x00 ; null descriptor

  ;code descriptor
  dw 0xFFFF ;1-2: max size segment
  dw 0x0000 ;3-4: half of base address
  db 0x00 ;5  : half half of base address
  db 0b10011010 ; access byte
  db 0b11001111 ; flag + high nibble
  db 0x00 ; half half of base address

  ;data descriptor
  dw 0xFFFF
  dw 0x0000
  db 0x00
  db 0b10010010
  db 0b11001111
  db 0x00
gdt_end:

gdt_desc:
  dw gdt_end - gdt_start - 1
  dd gdt_start

bits 32
idiot_mode:
  mov ax, 0x10
  mov es, ax
  mov ds, ax
  mov fs, ax
  mov gs, ax
  mov ss, ax
  jmp 0x08:0x7E00
  

