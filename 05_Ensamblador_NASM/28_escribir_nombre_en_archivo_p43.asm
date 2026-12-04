global _start

section .data
msg_error1 db "Error fatal, faltan argumentos", 10, 0
len_error1 equ $ - msg_error1

msg_error2 db "Error: no se pudo abrir el archivo", 10, 0
len_error2 equ $ - msg_error2

nombre db "Mi Nombre", 0

section .text
_start:
push ebp
mov ebp, esp
sub esp, 4

cmp dword [ebp+4], 2
jl .error_1

mov eax, 5
mov ebx, [ebp+12]
mov ecx, 0x241
mov edx, 0666q
int 0x80

mov [ebp-4], eax

test eax, eax
js .error_apertura

mov edi, 0

.ciclo_escritura:
cmp edi, 8
jge .fin_ciclo

mov eax, 4
mov ebx, [ebp-4]
lea ecx, [nombre + edi]
mov edx, 1
int 0x80

inc edi
jmp .ciclo_escritura

.fin_ciclo:
; El PDF termina aquí (faltan .error_1, .error_apertura y la salida)
