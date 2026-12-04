global main
extern printf, scanf

section .data
fmt_in: db "%d", 0 ; Formato para leer entero (scanf)
fmt_out: db "Numero: %d", 10, 0 ; Formato para escribir entero (printf)

section .bss
num: resd 1 ; Reserva 4 bytes (int) para almacenar el número

section .text
main:
; Configuración del marco de pila
push rbp
mov rbp, rsp

; --- EQUIVALENTE A: scanf("%d", &num); ---
mov rdi, fmt_in ; 1er argumento: puntero a la cadena de formato
mov rsi, num ; 2do argumento: dirección de memoria donde guardar el valor
mov rax, 0 ; 0 registros XMM usados (requerido en la convención de llamadas ABI)
call scanf

; --- EQUIVALENTE A: printf("Numero: %d\n", num); ---
mov rdi, fmt_out ; 1er argumento: puntero a la cadena de formato
mov esi, [num] ; 2do argumento: EL VALOR del entero guardado en num
mov rax, 0 ; 0 registros XMM usados
call printf

; Salida del programa (return 0)
mov eax, 0
pop rbp
ret
