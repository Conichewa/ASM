section .data
  number dq 123
section .text
global _start

_start:
  xor rcx, rcx    ; Digit count
  
  cmp qword [rel number], 0
  jz .zero

  mov rax, [rel number]
  mov rbx, 10

.loop:
  sub rsp, 1
  inc rcx
  xor rdx, rdx
  div rbx
  add rdx, '0'
  mov [rsp], dl
  test rax, rax
  jnz .loop
  jmp .print

.zero:
  sub rsp, 1
  inc rcx
  push byte '0'

.print:
  mov rax, 1
  mov rdi, 1
  lea rsi, [rsp]
  mov rdx, rcx
  syscall

.done:
  mov rax, 60
  xor rdi, rdi
  syscall
