section .data
  count dq 10
section .text
global _start

_start:
  mov rax, 9
  xor rdi, rdi
  mov rsi, [rel count]
  imul rsi, 8
  mov rdx, 3      ; PROT_WRITE | PROT_READ
  mov r10, 0x22   ; MAP_ANON | MAP_PRIVATE
  mov r8, -1
  xor r9, r9
  syscall

  cmp rax, -4095
  jae .alloc_err

  mov rbp, rsp
  push rax              ; ptr = rbp - 8

  mov rax, 1            ; curr
  mov rsi, [rbp - 8]    ; ptr
  xor rcx, rcx          ; idx
  mov rdx, [rel count]  ; count

.push_loop:
  mov [rsi + rcx * 8], rax
  inc rax
  inc rcx
  cmp rcx, rdx
  jl .push_loop

.add:
  xor rax, rax          ; sum
  mov rsi, [rbp - 8]    ; ptr
  xor rcx, rcx          ; idx
  mov rdx, [rel count]  ; count

.add_loop:
  add rax, [rsi + rcx * 8]
  inc rcx
  cmp rcx, rdx
  jl .add_loop

.free:
  push rax
  mov rax, 11
  mov rsi, [rbp - 8]
  mov rdi, [rel count]
  imul rdi, 8
  syscall

  pop rax

  mov rdi, rax
  mov rax, 60
  syscall

.alloc_err:
  mov rax, 60
  mov rdi, 1
  syscall
