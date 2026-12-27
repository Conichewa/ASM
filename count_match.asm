section .data
  numbers dq 1, 1, 2, 3, 7, 3, 4, 5, 6, 1, 1, 7
  count dq 12
section .text
global _start

_start:
  lea rdi, [rel numbers]
  mov rsi, [rel count]
  mov rdx, 3

  call count_array

  mov rdi, rax
  mov rax, 60
  syscall

count_array:
  xor rax, rax            ; count
  test rsi, rsi
  jz .count_array_done
  xor rcx, rcx            ; idx

.count_array_loop:
  cmp qword [rdi + rcx * 8], rdx
  jnz .count_array_continue
  inc rax
.count_array_continue:
  inc rcx
  cmp rcx, rsi
  jb .count_array_loop

.count_array_done:
  ret
