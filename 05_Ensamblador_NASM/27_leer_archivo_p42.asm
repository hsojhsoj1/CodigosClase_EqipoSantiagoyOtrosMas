; externos
global _start
section .data
    msg_error1 db "Error Fatal: faltan argumentos", 0xA
    msg_error2 db "Error: No se pudo abrir el archivo", 0
section .text
_start:
    push ebp
    mov ebp, esp
    sub esp, 6
    mov byte [ebp-6], 0
    cmp dword [ebp+4], 2
    jl .error_1
    mov eax, 5
    mov ebx, [ebp+12]
    mov ecx, 12                 ; REVISAR: modo lectura es 0
    int 0x80
    mov [ebp-4], eax
    test eax, eax
    js .error_apertura
.ciclo_lectura:
    mov eax, 3
    mov ebx, [ebp-4]
    lea ecx, [ebp-5]            ; en el apunte: mov ecx, [ebp-5]
    mov edx, 1
    int 0x80
    test eax, eax
    js .error_lectura
    jz .fin_ciclo_lectura
    lea ebx, [ebp-5]
    call print_str
    add esp, 4                  ; REVISAR: falta push ebx
    jmp .ciclo_lectura
.error_lectura:
    ; imprimir mensaje de error
.fin_ciclo_lectura:
    mov eax, 6
    mov ebx, [ebp-4]
    int 0x80
    jmp .salir
.error_apertura:
    push msg_error2
    call print_strl
    add esp, 4
    push dword [ebp+12]
    call print_strl
    add esp, 4
    jmp .salir
.error_1:
    push msg_error1
    call print_str
    add esp, 4
.salir:
    add esp, 6
    mov esp, ebp
    pop ebp
    mov eax, 1
    mov ebx, ebx
    int 0x80
