section .data
  err_msg db "Something went wrong mate...", 10
  err_msg_len equ $ - err_msg
  buffersize dq 128

section .text
global _start

_start:
  ; Setup stack
  sub rsp, [rel buffersize]

  ; Read input
  xor rax, rax
  xor rdi, rdi
  mov rsi, rsp
  mov rdx, [rel buffersize]
  syscall
  
  test rax, rax
  js .err_ext
  jz .exit

  ; Write output
  mov rdi, 1
  mov rsi, rsp
  mov rdx, rax
  call write_all

  ; Error checking
  test rax, rax
  js .err_ext

.exit:
  ; Exit normally
  mov rax, 60
  mov rdi, 0
  syscall

.err_ext:
  ; Print error message
  mov rax, 1
  mov rdi, 2
  mov rsi, err_msg
  mov rdx, err_msg_len
  syscall

  ; Exit with error code
  mov rax, 60
  mov rdi, 1
  syscall


write_all:
  ; rdi -> fd
  ; rsi -> char pointer
  ; rdx -> count
  mov rax, 1

.loop:
  test rdx, rdx   ; Test for remainder
  jz .done

  syscall         ; Write

  test rax, rax    ; Error checking
  jz .write_error
  js .done

  sub rdx, rax    ; Restore write state
  add rsi, rax
  mov rax, 1
  jmp .loop

.done:
  xor rax, rax
  ret

.write_error:
  mov rax, -5   ; -EIO
  ret
