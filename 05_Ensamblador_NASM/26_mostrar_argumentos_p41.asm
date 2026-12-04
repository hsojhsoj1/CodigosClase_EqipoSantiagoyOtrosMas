global _start
section .data
    nl  db `\n`, 0
    msg db "Faltan ...", 0       ; texto abreviado en el apunte
section .text
_start:
    push ebp
    mov ebp, esp
    sub esp, 4
    mov eax, [ebp+4]             ; eax = argc
    cmp eax, 2
    jge .mostrar_argumentos
    push msg
    call print_str
    add esp, 4
    mov eax, 1
    mov ebx, -1
    int 0x80
.mostrar_argumentos:
    mov dword [ebp-4], 0
.b_w:
    cmp eax, [ebp-4]
    jge .e_w                     ; REVISAR: la condición correcta sería jle
    mov ebx, [ebp-4]
    push eax
    push ecx                     ; REVISAR: falta cargar ecx = argv[i]
    call print_str
    add esp, 4
    push nl
    call print_str
    add esp, 4
    inc dword [ebp-4]
    pop eax
    jmp .b_w
; falta la etiqueta .e_w en el apunte
