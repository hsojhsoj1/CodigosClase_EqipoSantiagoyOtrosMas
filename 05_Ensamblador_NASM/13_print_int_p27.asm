; @param num  [ebp+8]
print_int:
    push ebp
    mov ebp, esp
    sub esp, 12
    mov eax, [ebp+8]
    lea edx, [ebp-1]      ; REVISAR: el buffer de 12 bytes empieza en [ebp-12]
    push edx
    call int_to_str
    add esp, 4
    push edx              ; REVISAR: edx se pierde tras la llamada
    call print_str
    add esp, 4
    mov esp, ebp
    pop ebp
    ret
