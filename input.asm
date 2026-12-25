section .data
section .text
global _start

_start:
  sub rsp, 32   ;reserve 32 bytes
  mov rdx, 32   ; I don't know that buy maybe it uses \0 like C
  xor rax, rax  ; sys_read
  xor rdi, rdi  ; stdin
  mov rsi, rsp; pointer
  syscall

  mov rdx, rax
  mov rax, 1
  mov rdi, 1
  mov rsi, rsp
  syscall

  mov rax, 60
  mov rdi, 0
  syscall
