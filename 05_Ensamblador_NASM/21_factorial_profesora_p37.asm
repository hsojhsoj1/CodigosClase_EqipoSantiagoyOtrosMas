; "Fact corregido por profesora"
factorial:
    push ebp
    mov ebp, esp
    push esi
    sub esp, 4              ; int t1
    mov esi, [ebp+12]       ; esi = n
    cmp esi, 0
    je .end
    mov dword [ebp-8], 1
.while:
    cmp esi, 1
    je .end
    mov ecx, esi            ; ecx = i
    cmp ecx, 1
    jle .end_f
    mov eax, [ebp-8]
    mul esi
    mov [ebp-8], eax
    sub esi, 1
    jmp .while
.end:
    mov dword [ebp+8], 1
    jmp .epilogo
.end_f:
    mov eax, [ebp-8]
    mov [ebp+8], eax
.epilogo:
    pop esi                 ; REVISAR: falta add esp, 4 antes
    mov esp, ebp
    pop ebp
    ret
; El orden de las líneas sigue las flechas del pizarrón: conviene compararlo con la foto.
