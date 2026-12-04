; Fragmento (solo prólogo)
global int_to_str
section .text
int_to_str:
    push ebp
    mov ebp, esp
    push ebx
    push esi
    push edi

    mov eax, [ebp+8]
    mov edi, [ebp+12]
    mov esi, edi
