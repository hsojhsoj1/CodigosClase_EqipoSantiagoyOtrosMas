section .data
    mensaje db "Hola mundo", 10   ; el final de la línea está cortado en el PDF
    longitud equ $ - mensaje

section .text
    global _start

    _start:
        mov eax, 4
        mov ebx, 1
        mov ecx, mensaje
        mov edx, longitud
        int 0x80
