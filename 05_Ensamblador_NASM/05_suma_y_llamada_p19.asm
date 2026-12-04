section .data
    a dd 4                  ; en el apunte: "a add 4"
    b dd 5
    c dd ?

; --- Llamada ---
    push c
    push b
    push a                  ; REVISAR: empuja direcciones; para valores usar dword [a]
    call suma
    add esp, 8              ; REVISAR: son 3 push (12 bytes)

; --- Función ---
suma:
    push ebp
    mov ebp, esp
    sub esp, 4
    mov eax, [ebp+8]
    mov ebx, [ebp+12]
    add eax, ebx
    mov [ebp-4], eax
    mov [ebp+16], eax       ; en el apunte: [ebp]+16
    mov esp, ebp
    pop ebp
    ret                     ; en el apunte: "return"
