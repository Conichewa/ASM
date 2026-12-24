section .data
  numbers db 5, 20, 55, 10, 40
  count dq 5

section .text
global _start

_start:
  xor rax, rax
  lea rsi, [rel numbers]  ; Arr pointer
  xor rbx, rbx            ; Counter
  mov al, [rsi]           ; Max

.loop:
  inc rbx
  cmp rbx, [rel count]
  jge .exit

  cmp al, [rsi + rbx]
  jg .loop
  mov al, [rsi + rbx]
  jmp .loop

.exit:
  mov rdi, rax
  mov rax, 60
  syscall
