extern print_int
extern print_str
section .text
    global print_array

print_array:
    push ebp
    mov ebp, esp
    push esi
    push ebx
    mov esi, 0
    mov ebx, [ebp+8]
.begin_print:
    cmp esi, [ebp+12]
    jge .end_print
    mov eax, 4
    mul esi
    mov ecx, [ebp+8]
    add ecx, eax
    push dword [ecx]
    call print_int
    add esp, 4           ;; pop
    push dword 2
    push str1            ; REVISAR: str1 no está declarada
    call print_str
    add esp, 8
    inc esi
    jmp .begin_print
.end_print:
    call print_ln
    pop ebx
    pop esi
    mov esp, ebp
    pop ebp
    ret
