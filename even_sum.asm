; Sum all even numbers between 1 and 100
section .data
section .text
global _start

_start:
  xor rax, rax
  mov rbx, 2        ; To be smart, from 2 we start

.loop:
  add rax, rbx      ; Add and move up by 2
  add rbx, 2

  cmp rbx, 101      ; Loop to 100
  jl .loop

.done:
  mov rax, 60       ; Normal exit
  xor rdi, rdi
  syscall
