section .data
section .text
global _start

_start:
  mov rax, 13
  and rax, 11   ; AND 13 "and" 11 ;)
                ; rax should be 9 at this point

  mov rbx, 12
  or rbx, 10    ; ORing 12 and 10
                ; rbx should be 14 at this point
  
  mov rcx, 12
  xor rcx, 10   ; XORing 12 and 10
                ; rcx should be 6 at this point
  
  not al    ; Notting 9
            ; al should be 246 at this point

.exit:
  mov rax, 60
  mov rdi, 0
  syscall
