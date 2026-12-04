; esi no cambia; guarda la dirección base de la cadena
str_rev:
    push ebp
    mov ebp, esp
    push esi
    sub esp, 16                ; REVISAR: se usa [ebp-20]

    push dword [ebp+8]
    call str_len
    add esp, 4
    mov [ebp-8], eax
    mov dword [ebp-12], 0      ; left
    mov eax, [ebp-8]
    dec eax
    mov [ebp-16], eax          ; right
    ; REVISAR: falta mov esi, [ebp+8]

.start:
    mov eax, [ebp-12]
    mov ebx, [ebp-16]
    cmp eax, ebx
    jge .end

    mov eax, [ebp-12]
    mov cl, [esi+eax]
    mov [ebp-20], cl

    mov ebx, [ebp-16]
    mov dl, [esi+ebx]
    mov [esi+eax], dl

    mov cl, [ebp-20]
    mov [esi+ebx], cl

    inc dword [ebp-12]
    dec dword [ebp-16]
    jmp .start

.end:
    add esp, 16
    pop esi
    mov esp, ebp
    pop ebp
    ret                        ; no aparece en p22, sí en el pizarrón
