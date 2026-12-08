global _start

section .text
_start:
    mov rax, 1          ; sys_write
    mov rdi, 1          ; fd 1 = stdout
    lea rsi, [rel msg]  ; message address
    mov rdx, len        ; message length
    syscall

    mov rax, 60         ; sys_exit
    xor rdi, rdi        ; exit code 0
    syscall

section .data
    msg db "hello world", 10
    len equ $ - msg
