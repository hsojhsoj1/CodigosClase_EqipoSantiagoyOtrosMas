print_array:
    ; ...
    mov esi, 0
    mov ebx, [ebp+xx]       ; ebx = &a   (xx sin definir en el apunte)
.loop_print:
    mov eax, [ebx+esi*4]
    call print_int
    inc esi
    jmp .loop_print         ; fragmento: sin condición de salida
