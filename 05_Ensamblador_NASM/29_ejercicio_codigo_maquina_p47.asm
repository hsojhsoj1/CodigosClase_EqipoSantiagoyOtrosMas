mov eax, 15
mov ebx, 100
mov ecx, 1234h

mov edx, eax
mov eax, [ebx]
mov [ecx], edx

mov byte [eax], 5
mov word [ebx], 1234h
mov dword [ecx], 12345678h
