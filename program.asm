section .data
    mensagem db "Ola, Assembly!", 10
    tamanho equ $ - mensagem

section .text
    global _start

_start:
    ; write(1, mensagem, tamanho)
    mov rax, 1
    mov rdi, 1
    mov rsi, mensagem
    mov rdx, tamanho
    syscall

    ; exit(0)
    mov rax, 60
    xor rdi, rdi
    syscall
