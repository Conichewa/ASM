section .data
  numbers dq 10, 20, 30, 40, 50
  count dq 5
section .text
global _start

_start:
  lea rdi, [rel numbers]
  mov rsi, [rel count]
  call sum_array

  mov rdi, rax
  mov rax, 60
  syscall

sum_array:
  push rbp

  xor rax, rax    ; Sum
  xor rcx, rcx    ; idx

.sum_loop:
  add rax, [rdi + rcx * 8]
  inc rcx
  cmp rcx, rsi
  jl .sum_loop

  pop rbp
  ret
