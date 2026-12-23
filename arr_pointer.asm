section .data
  numbers dq 10, 20, 30, 40, 50

section .text
global _start

_start:
  lea rsi, [rel numbers]            ; Array pointer
  lea r8, [rel numbers + 5 * 8]     ; End of array
  xor rbx, rbx                      ; Accumulator

.loop:
  add rbx, [rsi]
  lea rsi, [rsi + 8]

  cmp rsi, r8
  jl .loop

  mov rdi, rbx
  mov rax, 60
  syscall
