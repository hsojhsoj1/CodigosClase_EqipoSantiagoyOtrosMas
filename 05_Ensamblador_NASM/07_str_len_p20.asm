global str_len

section .text
; @param  str
; @return eax
str_len:
    push ebp
    mov ebp, esp
    push esi
    sub esp, 4                 ; int len
    mov dword [ebp-8], 0       ; len = 0
    mov esi, [ebp+8]           ; esi = &str
.start:
    add esi, [ebp-8]           ; REVISAR: acumula len en cada vuelta
    cmp byte [esi], `\0`
    je .end
    inc dword [ebp-8]
    jmp .start
.end:
    mov eax, [ebp-8]
    add esp, 4
    pop esi
    mov esp, ebp               ; REVISAR: sobra, deja mal el marco
    pop ebp
    ret
