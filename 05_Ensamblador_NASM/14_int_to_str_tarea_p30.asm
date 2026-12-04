int_to_str:
    push ebp
    mov ebp, esp
    push esi

    xor esi, esi

    cmp dword [ebp + 8], 0
    jge L1

    mov eax, [ebp + 12]
    mov byte [eax], '-'
    inc esi
    neg dword [ebp + 8]

L1:
    cmp dword [ebp + 8], 0
    jne L2

    mov eax, [ebp + 12]
    mov byte [eax + esi], '0'
    inc esi
    jmp L3

L2:
    cmp dword [ebp + 8], 0
    jle L3

    mov eax, [ebp + 8]
    xor edx, edx
    mov ecx, 10
    div ecx

    mov [ebp + 8], eax

    add dl, '0'
    mov eax, [ebp + 12]
    mov [eax + esi], dl

    inc esi
    jmp L2

L3:
    mov eax, [ebp + 12]
    mov byte [eax + esi], 0

    push dword [ebp + 12]
    call str_rev
    add esp, 4

    pop esi
    mov esp, ebp
    pop ebp
    ret
