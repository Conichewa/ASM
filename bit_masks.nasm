; bit 0 -> sound
; bit 1 -> notifications
; bit 2 -> dark mode
; bit 3 -> airplane mode

section .data
section .text
global _start

_start:
  mov al, 00001010b    ; airplane mode and notifications at the same time and not dark mode on? what a psycopath

  or al, 1b           ; enable sound
  and al, 11110111b   ; turn off airplane mode, social today are we?
  xor al, 100b   ; toggle dark mode, finally a decision I can get behind
  test al, 10b   ; checking if notifications are on
  jz .notifications_off

  mov rdi, 1
  jmp .exit

.notifications_off:
  xor rdi, rdi

.exit:
  mov rax, 60
  syscall
