fibonacci:
    push ebp
    mov ebp, esp
    sub esp, 4
    mov eax, [ebp+12]
    cmp eax, 0
    jnz .if_2
    mov dword [ebp+8], 0
    ret                      ; REVISAR: sale sin restaurar ebp/esp
.if_2:
    cmp eax, 1
    jne .ret
    mov dword [ebp+8], 1
    ret
.ret:
    dec eax
    push eax
    sub esp, 4
    call fibonacci
    pop eax
    add esp, 4
    ; mov [ebp-4], eax
    mov ebx, [ebp+12]
    dec ebx
    dec ebx
    push ebx
    sub esp, 4
    call fibonacci
    pop ebx
    add esp, 4
    add eax, ebx
    mov [ebp+8], eax
    mov esp, ebp
    pop ebp
    ret
