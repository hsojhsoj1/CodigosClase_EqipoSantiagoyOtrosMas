section .data
    msg db "hola mundo", 10
    len equ $-msg

global _start          ; en el apunte: "global_"
section .text
; imprimir hola mundo
_start:
    mov eax, 4         ; syscall write
    mov ebx, 1         ; std out
    mov ecx, msg       ; dirección del mensaje
    mov edx, len
    int 0x80
    mov eax, 0         ; syscall exit  REVISAR: exit es 1
    mov ebx, 0
    int 0x80
