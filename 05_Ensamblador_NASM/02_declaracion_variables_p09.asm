section .data
; nombre   tipo  valor
x          db    "x"
i          dw    3
l          dq    0
contador   dd    0
a          db    0          ; REVISAR: "a" se repite en .bss
Max        equ   100
y          db    ?

section .bss
; nombre   tipo  cantidad
x          resb  5          ; REVISAR: "x" ya existe en .data
a          resb  1
f          resd  10
