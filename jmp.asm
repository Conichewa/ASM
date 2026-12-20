segment .data
  greater_msg db "First number is greater", 10
  greater_msg_len equ $ - greater_msg

  lesser_msg db "Second number is greater", 10
  lesser_msg_len equ $ - lesser_msg

segment .text
global _start

_start:
  mov rax, 5
  mov rbx, 10

  cmp rax, rbx

  jg .greater

  mov rsi, lesser_msg
  mov rdx, lesser_msg_len
  jmp .print

.greater:
  mov rsi, greater_msg
  mov rdx, greater_msg_len

.print:
  mov rax, 1
  mov rdi, 1
  syscall

  mov rax, 60
  xor rdi, rdi
  syscall
