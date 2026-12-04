global main
extern printf
extern scanf

section .rodata
fmt_in db "%d", 0
fmt_out db "El factorial de %d es: %d", 10, 0 ; 10 es el caracter de salto de linea

section .text

factorial:
    push ebp
    mov ebp, esp
    ; Cargar n en eax
    mov eax, dword [ebp+8]
    ; Caso Base: si n <= 1, retorna 1
    cmp eax, 1
    jle .caso_base
    ; Caso recursivo:
    dec eax                 ; Preparar (n - 1)
    push eax                ; Pasar (n - 1) como arg
    call factorial          ; llamada recursiva
    add esp, 4              ; limpiar argumento
    ; multiplicar resultado (eax) por el n original ([ebp+8])
    imul eax, dword [ebp+8]
    jmp .fin
.caso_base:
    mov eax, 1              ; Retornar 1
.fin:
    ; epilogo
    mov esp, ebp
    pop ebp
    ret

main:
    push ebp
    mov ebp, esp
    sub esp, 4              ; Variable loc en [ebp-4] para guardar n
    ; leer num ingresado
    lea eax, [ebp-4]        ; direccion de var local
    push eax                ; 2do argumento: &n
    push fmt_in             ; 1er argumento: "%d"
    call scanf
    add esp, 8              ; limpiar 2 argumentos de la pila (2*4 = 8 bytes)
    ; llamar a factorial(n)
    push dword [ebp-4]      ; Pasar el valor de 'n' como argumento
    call factorial
    add esp, 4              ; limpiar argumento de la pila
    ; El resultado devuelto queda en eax
    ; Imprimir el resultado
    push eax                ; 3er argumento: n! (resultado)
    push dword [ebp-4]      ; 2do argumento: n (original)
    push fmt_out            ; 1er argumento: formato de salida
    call printf
    add esp, 12             ; limpiar 3 argumentos de la pila
    ; Retorno de main
    mov eax, 0
    mov esp, ebp
    pop ebp
    ret
