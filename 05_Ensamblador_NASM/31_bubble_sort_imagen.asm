bubble_sort:
    push ebp
    mov ebp, esp
    push edi
    push esi
    push ebx

    mov ebx, [ebp+8]        ; dir del arreglo
    mov esi, 0              ; i = 0
    mov edx, [ebp+12]       ; edx = n
    dec edx

comienzo_w1:
    cmp esi, edx            ; t2 = i < t1
    jge end_w1
    mov edi, 0              ; j = 0
    mov ecx, edx
    sub ecx, esi            ; t3 = t1 - i
    ; t5 = j*4
comienzo_w2:
    cmp edi, ecx            ; t4 = j < t3
    jge end_w2

    mov eax, [ebx+edi*4]    ; t6 = a[j]   (en la hoja sobra ", edx")
    push edx                ; guardo t1 (no quedan registros)
    mov edx, [ebx+edi*4+4]  ; t8 = a[j+1]  (t7 = t5+4)

    cmp eax, edx            ; t9 = t6 <= t8
    jle end_cmp             ; ifFalse
    ; swap tmp = t6
    mov [ebx+edi*4], edx
    mov [ebx+edi*4+4], eax

end_cmp:
    pop edx                 ; recupero t1
    inc edi                 ; j = j+1
    jmp comienzo_w2

end_w2:
    inc esi                 ; i = i+1
    jmp comienzo_w1

end_w1:
    pop ebx
    pop esi
    pop edi
    pop ebp
    ret
