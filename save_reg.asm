section .data
section .text
global _start

_start:
  mov rdi, 68
  mov rsi, 1
  call calculate

  mov rdi, rax
  mov rax, 60
  syscall

calculate:
  push rbx
  mov rbx, rdi
  add rbx, rsi
  mov rax, rbx
  pop rbx
  ret
