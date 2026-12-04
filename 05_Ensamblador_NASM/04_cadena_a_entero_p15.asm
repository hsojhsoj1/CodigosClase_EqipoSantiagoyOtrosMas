; Programa incompleto en los apuntes
section .data
    num    dd ?
    i      db 0
    signo  db 1
    msg    db "Ingresa un número"
    len    equ $-msg

section .bss
    str    resb 12          ; REVISAR: str es una instrucción en NASM, usar otro nombre

section .text
    global _start
stoi:                      ; REVISAR: debería ser _start
    mov eax, 4
    mov ebx, 1
    mov ecx, msg
    mov edx, len
    int 0x80

    mov eax, 3
    mov ebx, 0
    mov ecx, str
    mov edx, 12
    int 0x80
    cmp byte [str], '-'
    jne sin_signo
    neg byte [signo]
    inc byte [i]

sin_signo:
    mov dword [num], 0
    mov ebx, str
    mov esi, [i]           ; REVISAR: i es de 1 byte (usar movzx)
    cmp byte [ebx+esi], `\n`
    je fin
    mov al, [ebx+esi]
    sub al, '0'
