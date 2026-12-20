segment .data
  less_msg db "First number is smaller", 10
  less_msg_len equ $ - less_msg

  more_msg db "First number is greater", 10
  more_msg_len equ $ - more_msg

  equal_msg db "Numbers are equal", 10
  equal_msg_len equ $ - equal_msg

segment .text
global _start

_start:
  mov rax, 69
  mov rbx, 68

  cmp rax, rbx

  jg .greater
  jl .lesser

  mov rsi, equal_msg      ; Equality message
  mov rdx, equal_msg_len
  jmp .print

.greater:
  mov rsi, more_msg       ; Greater message
  mov rdx, more_msg_len
  jmp .print

.lesser:
  mov rsi, less_msg       ; Lesser message
  mov rdx, less_msg_len

.print:
  mov rax, 1              ; Print to stdout
  mov rdi, 1
  syscall

.done:
  mov rax, 60             ; Exit normally
  xor rdi, rdi
  syscall
