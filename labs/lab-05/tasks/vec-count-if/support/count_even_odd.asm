%include "printf64.asm"

%define ARRAY_SIZE 10

section .data
    qword_array dq 1392, 12544, 7991, 6992, 7202, 27187, 28789, 17897, 12988, 17992

section .text
extern printf
global main
main:
    push rbp
    mov rbp, rsp
    
    xor r8, r8
    xor r9, r9
    mov rcx, ARRAY_SIZE

loop_instr:
    mov rax, qword [qword_array + 8 * rcx - 8]
    xor rdx, rdx
    mov rbx, 2
    div rbx
    cmp rdx, 0
    jne add_odd
    inc r8
    jmp loop_test
add_odd:
    inc r9    
loop_test:
    loop loop_instr
    
    PRINTF64 `Num even is %u, num odd is %u\n\x0`, r8, r9
    leave
    ret
