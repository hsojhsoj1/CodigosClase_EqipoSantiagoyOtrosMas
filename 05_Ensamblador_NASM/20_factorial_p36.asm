global factorial

section .text
factorial:
    push ebp            ; guardar ebp del llamador
    mov ebp, esp        ; ebp = base de este marco
    push ebx            ; guardar ebx (callee-saved)

    mov ecx, [ebp+8]    ; ecx = n
    mov eax, 1          ; fact = 1
    mov ebx, 2          ; i = 2
.bucle:
    cmp ebx, ecx
    jg .fin             ; si i > n
    mul eax, ebx        ; REVISAR: mul lleva un solo operando -> mul ebx
    inc ebx
    jmp .bucle
.fin:
    pop ebx             ; restaurar ebx
    pop ebp             ; restaurar ebp
    ret
