fibonacci:
    push ebp
    mov ebp, esp
    sub esp, 4              ; Reservar espacio para variable local [ebp-4]
    mov eax, [ebp+12]       ; Cargar parametro num  (REVISAR: con un solo push es [ebp+8])
    ; caso base 1:
    cmp eax, 0
    jnz .if_2
    mov eax, 0              ; Retornar 0 en eax
    jmp .fin
.if_2:
    ; caso base 2: n = 1
    cmp eax, 1
    jne .ret
    mov eax, 1              ; Retornar 1 en eax
    jmp .fin
.ret:
    ; Caso recursivo
    dec eax                 ; eax = n-1
    push eax                ; Pasar (n-1) a la pila
    call fibonacci          ; Fibonacci(n-1)
    add esp, 4              ; limpiar parametro de la pila
    mov [ebp-4], eax        ; Guardar resultado de Fibo(n-1) en var local
    mov ebx, [ebp+12]       ; Cargar el num original
    sub ebx, 2              ; ebx = n-2
    push ebx                ; Pasar (n-2) a la pila
    call fibonacci          ; Fibonacci(n-2)
    add esp, 4              ; Limpiar parametro de la pila
    add eax, [ebp-4]        ; eax = Fibo(n-2) + Fibo(n-1)
.fin:
    mov esp, ebp
    pop ebp
    ret
