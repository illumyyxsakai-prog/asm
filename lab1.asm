.data
    b dd 8
    d dd 12
    a dd 16
    c dd 16
.data?
    t dd ?
.code
main proc

    mov eax, 2
    imul c
    cdq
    idiv a
    mov ebx, eax

    mov eax, d
    imul d
    sub ebx, eax

    mov eax, d
    add eax, a
    dec eax
    mov ecx, eax

    mov eax, ebx
    cdq
    idiv ecx
    mov t, eax

    ret
main endp
end