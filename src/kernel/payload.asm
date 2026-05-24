bits 32

framebuffer_addr equ 0xFD000000
pixel_data equ 0xFF0000FF

global _start
_start:
  jmp 0x00008000

; push address
; push sector address
; push sector size

global read_sector
read_sector:
  push ebp ; 0, + ret as 4
  mov ebp, esp
  mov dx, 0x1F2 ; sector size

  mov al, [ebp + 8]
  out dx, al
  inc dx
  
  mov al, [ebp + 12]
  out dx, al ;0x1F3
  inc dx
  mov al, [ebp + 13]
  out dx, al ;0x1F4
  inc dx
  mov al, [ebp + 14]
  out dx, al ; 0x1F5
  inc dx

  mov al, 0b11100000
  out dx, al ; 0x1F6
  inc dx

  mov al, 0x20
  out dx, al ; 0x1F7

  .wait:
    in al, dx
    test al, 0x80 ; is the BSY bit set
    jnz .wait
    in al, dx
    test al, 0x08 ; IS DRQ not set
    jz .wait
  
  mov dx, 0x1F0
  mov edi, [ebp + 16]
  mov ecx, [ebp + 8]
  shl ecx, 8
  rep insw

  pop ebp
  ret
  







  
