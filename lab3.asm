.data
    numbers dword -3, 12, -5, -6, 7, -9, 4, -2
    i dw 0
.code
main proc

    lea rbx, numbers
    mov i, 0
    mov eax, 1

for_start:
    cmp i, 8
    jnl for_end

    movzx rsi, i
    mov edx, [rbx+rsi*4]
    cmp edx, 0
    jl if_2
    jmp inc_i

if_2:
    mov ecx, edx
    imul ecx, ecx
    imul eax, ecx

inc_i:
    inc i
    jmp for_start

for_end:
    ret
main endp
end