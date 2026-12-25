section .data
  filename db "test.txt", 0
  %define BUFFERSIZE 128
section .text
global _start

_start:
  ; Open the file
  mov rax, 257                    ; sys_openat
  mov rdi, -100                   ; CWD
  lea rsi, [rel filename]         ; Char pointer
  xor rdx, rdx                    ; O_RDONLY
  xor r10, r10                    ; Not creating a file
  syscall

  ; Error Checking
  test rax, rax
  js .error_exit
  mov rbx, rax                    ; Store file descriptor

  xor r8, r8                      ; Byte counter
  sub rsp, BUFFERSIZE             ; Read buffer
  jmp .read_loop

.check_loop:
  test r8, r8
  jz .done_io
  jnz .done_reading

.read_loop:
  cmp r8, BUFFERSIZE              ; Check buffer capacity
  je .done_reading
  ; Read from file
  mov rdi, rbx                    ; File descriptor
  mov rax, 0
  mov rsi, rsp
  add rsi, r8
  mov rdx, BUFFERSIZE
  sub rdx, r8
  syscall

  test rax, rax                   ; Check read State
  js .error_exit                  ; Read failure
  jz .check_loop

  add r8, rax                     ; Add to read bytes
  jmp .read_loop                  ; Read more

.done_reading:
  ; Write output
  mov rdx, r8                    ; Bytes read
  xor r8, r8                     ; reset r8
  mov rax, 1
  mov rdi, 1
  mov rsi, rsp
  syscall
  jmp .read_loop

.done_io:
  ; Close file
  mov rax, 3
  mov rdi, rbx
  syscall

  mov rax, 60
  mov rdi, 0
  syscall

.error_exit:
  mov rax, 60
  mov rdi, 1
  syscall
