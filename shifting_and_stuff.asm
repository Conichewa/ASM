section .data
section .text
global _start

_start:
  mov al, 00001101b

  or al, 10000b     ; Set bit 4               00011101b
  and al, 11111011b  ; clear bit 2            00011001b
  xor al, 00000001b  ; flip bit 0             00011000b
  shr al, 1         ; shift right by one      00001100b
  test al, 1000b     ; test bit 3
  jz .bit3_off
  
  mov rdi, 1
  jmp .exit

.bit3_off:
  xor rdi, rdi

.exit:
  mov rax, 60
  syscall
