nombre db "archivo.txt", 0
    ; ...
    mov eax, 5
    mov ebx, nombre
    mov ecx, 0
    int 0x80
    test eax, eax          ; como cmp: afecta ZF, SF, PF
    js .error_apertura
    mov esi, eax
