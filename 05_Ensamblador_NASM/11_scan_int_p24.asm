section .bss
    buffer resb 12

section .text
; @details: función para leer un entero
; @param dir  eax
scan_int:
    push ebp
    mov ebp, esi          ; REVISAR: debe ser mov ebp, esp
    ; sys_read
    mov eax, 3
    mov ebx, 0
    mov ecx, buffer
    mov edx, 12
    int 0x80
    push buffer
    call str_to_int
    ; incompleto en el pizarrón
