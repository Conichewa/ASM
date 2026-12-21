section .data
section .text
global _start

_start:
  mov rax, 25
  mov rbx, 40

  cmp rax, rbx
  jg .greater
  jmp .not_greater  ; This is exronious, if that is the correct way to spell it

.not_greater:
  xor rdi, rdi
  jmp .exit

.greater:
  mov rdi, 1

.exit:
  mov rax, 60
  syscall


