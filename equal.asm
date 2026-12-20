section .data
  equal_msg db "Numbers are equal", 10
  equal_msg_len equ $ - equal_msg

  unequal_msg db "Numbers are different", 10
  unequal_msg_len equ $ - unequal_msg

section .text
global _start

_start:
  mov rax, 69
  mov rbx, 68

  cmp rax, rbx

  je .equal

  mov rsi, unequal_msg      ; Put unequal_msg pointer in rsi
  mov rdx, unequal_msg_len  ; Put the length of unequal_msg in rdx
  jmp .print

.equal:
  mov rsi, equal_msg        ; Put equal_msg pointer in rsi
  mov rdx, equal_msg_len    ; Put the length of equal_msg in rdx

.print:
  mov rax, 1               ; sys-write
  mov rdi, 1               ; stdout
  syscall

  mov rax, 60              ; sys-exit
  xor rdi, rdi             ; exit code 0
  syscall
