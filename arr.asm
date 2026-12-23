section .data
  numbers dq 10, 20, 30, 40, 50

section .text
global _start

_start:
  xor rbx, rbx    ; Sum
  xor rcx, rcx    ; Index

.loop:
  add rbx, [numbers + rcx * 8]
  inc rcx

  cmp rcx, 5
  jl .loop

  mov rax, 60
  mov rdi, rbx
  syscall
