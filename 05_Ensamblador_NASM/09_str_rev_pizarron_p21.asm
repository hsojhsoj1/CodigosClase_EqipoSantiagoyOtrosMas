; Versión con ciclo simplificado (prólogo/epílogo del mismo pizarrón)
str_rev:
    push ebp
    mov ebp, esp
    push esi
    sub esp, 16
    push dword [ebp+8]
    call str_len
    add esp, 4
    mov [ebp-8], eax           ; len
    mov dword [ebp-12], 0      ; left = 0
    mov eax, [ebp-8]
    dec eax
    mov [ebp-16], eax          ; right = len-1
    mov esi, [ebp+8]
.start:
    mov eax, [ebp-12]
    mov ebx, [ebp-16]
    cmp eax, ebx
    jge .end
    mov cl, [esi+eax]
    mov ch, [esi+ebx]
    mov [esi+eax], ch
    mov [esi+ebx], cl
    inc dword [ebp-12]
    dec dword [ebp-16]
    jmp .start
.end:
    add esp, 16
    pop esi
    mov esp, ebp
    pop ebp
    ret
