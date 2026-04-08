; SPDX-License-Identifier: BSD-3-Clause

%include "printf64.asm"

%define ARRAY_SIZE    10

section .data
    qword_array dq 1392, -12544, -7992, -6992, 7202, 27187, 28789, -17897, 12988, 17992

section .text
extern printf
global main
main:
    push rbp
    mov rbp, rsp

    xor r8, r8
    xor r9, r9
    mov rcx, ARRAY_SIZE
    
test_element:
    mov rax, qword [qword_array + 8 * rcx - 8]
    cmp rax, 0
    jl add_neg
    inc r8
    jmp loop_test
add_neg:
    inc r9
loop_test:
    loop test_element
   
    PRINTF64 `Num pos is %u, num neg is %u\n\x0`, r8, r9
    
    leave
    ret

