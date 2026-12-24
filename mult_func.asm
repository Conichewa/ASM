section .data
section .text
global _start

_start:
  mov rdi, 6
  mov rsi, 7
  call multply_numbers

  mov rdi, rax
  mov rax, 60
  syscall

multply_numbers:
  mov rax, rdi
  imul rax, rsi
  ret
