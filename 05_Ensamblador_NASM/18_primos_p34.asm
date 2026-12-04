section .data
; Arreglo prueba
arreglo dd 2, 3, 4, 7, 10, 13, 15, 17, 20
n dd 9

; Formatos de impresión
msg_primo db "%d es primo", 10, 0
msg_noprimo db "%d No es primo", 10, 0

section .text
global main
extern printf

main:
    push ebp
    mov ebp, esp

    mov ecx, 0              ; ecx = indice i = 0

bucle_principal:
    cmp ecx, [n]            ; ¿i >= n?
    jge fin_programa

    ; Guardar ecx antes de llamadas a subrutinas
    push ecx

    ; Obtener el elem del arreglo
    mov eax, [arreglo + ecx*4]

    ; Evaluación
    push eax                ; Pasar elem como arg a es_primo
    call es_primo
    add esp, 4              ; Limpiar argumento

    pop ecx                 ; Recuperar indice i
    ; REVISAR: eax (resultado de es_primo) se sobrescribe y edx nunca recibe el número
    mov eax, [arreglo + ecx*4]   ; Recuperar valor original
    cmp eax, 1
    je imprimir_primo

imprimir_no_primo:
    push ecx                ; Salvar ecx
    push edx
    push msg_noprimo
    call printf
    add esp, 8
    pop ecx
    jmp siguiente_elem

imprimir_primo:
    push ecx                ; Salvar ecx
    push edx
    push msg_primo
    call printf
    add esp, 8
    pop ecx

siguiente_elem:
    inc ecx                 ; i++
    jmp bucle_principal

fin_programa:
    mov eax, 0
    mov esp, ebp
    pop ebp
    ret

; ----------------------
; Subrutina: es_primo
; Recibe: parametro en stack [ebp+8] (num a evaluar)
; Retorna: EAX = 1 si es primo, EAX = 0 si no lo es
; ----------------------
es_primo:
    push ebp
    mov ebp, esp
    push ebx                ; Preservar ebx

    mov ebx, [ebp+8]        ; ebx = num

    cmp ebx, 1
    jle no_es_primo         ; Si num <= 1 -> no es primo
    cmp ebx, 2
    je es_primo_si          ; Si num == 2 es primo
    mov ecx, 2              ; Divisor i = 2
loop_primo:
    mov eax, ecx
    imul eax, ecx           ; eax = i*i
    cmp eax, ebx
    jg es_primo_si          ; Si i*i > num -> es primo

    ; Hacer la division num / i
    mov eax, ebx
    cdq                     ; Extender signo de EAX a EDX:EAX para idiv
    idiv ecx                ; EDX = residuo (num % i)

    cmp edx, 0
    je no_es_primo          ; Si res == 0 -> no es primo
    inc ecx                 ; i++
    jmp loop_primo

no_es_primo:
    mov eax, 0
    jmp fin_es_primo

es_primo_si:
    mov eax, 1

fin_es_primo:
    pop ebx
    mov esp, ebp
    pop ebp
    ret
