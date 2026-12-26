section .data
  filename db "test.txt", 0
section .text
global _start

_start:
; Open file
  mov rax, 257
  mov rdi, -100
  mov rsi, filename
  xor rdx, rdx
  xor r10, r10
  syscall
  
; Check Errors
  test rax, rax
  js .err_ext

; Store fd
  mov rbp, rsp
; fd = rbp - 8
  push rax

; Seek end
  mov rax, 8
  mov rdi, [rbp - 8]
  xor rsi, rsi
  mov rdx, 2
  syscall
  
; Check Errors
  test rax, rax
  js .err_ext
; size = rbp - 16
  push rax

; Seek ~16 back
  mov rax, 8
  mov rdi, [rbp - 8]
  mov rdx, 1
; First let's see how big the file was
  cmp qword [rbp - 16], 16
  jge .big_file
  mov rsi, [rbp - 16]
  imul rsi, -1
  jmp .seek_back
.big_file:
  mov rsi, -16
.seek_back:
  syscall

; Check Errors
  test rax, rax
  js .err_ext

; snippet = rdp - 32
  sub rsp, 16

; Read 16 bytes, I'm gonna ignore partial reads here
  mov rax, 0
  mov rdi, [rbp - 8]
  lea rsi, [rbp - 32]
; This is fine, worst case scenario we are reading less bytes
  mov rdx, 16
  syscall

; Write back, same here, no partials considered
  mov rax, 1
  mov rdi, 1
  lea rsi, [rbp - 32]
  cmp qword [rbp - 16], 16
  jge .write_16
  mov rdx, [rbp - 16]
  jmp .write_back
.write_16:
  mov rdx, 16
.write_back:
  syscall

; Close file
  mov rax, 3
  mov rdi, [rbp - 8]
  syscall


; Exit normally
  mov rax, 60
  mov rdi, [rbp -16]
  syscall

; I know this can backfire when file is literally 1 byte long, but hey, what can you do? I don't know how to print numbers
.err_ext:
  mov rax, 60
  mov rdi, 1
  syscall
