; SPDX-License-Identifier: BSD-3-Clause

%include "printf64.asm"

section .data
    N: dq 7          ; N-th fibonacci number to calculate

section .text
    global main
    extern printf

main:
    push rbp
    mov rbp, rsp

    mov rcx, QWORD [N]       ; we want to find the N-th fibonacci number; N = RCX = 7
    PRINTF64 `%d\n\x0`, rcx  ; DO NOT REMOVE/MODIFY THIS LINE
    
    xor r8, r8
    mov r9, 1
   
    cmp rcx, 0
    je zero_case
    cmp rcx, 1
    je one_case
        
fibo_loop:
    xor r10, r10
    add r10, r8
    add r10, r9
    mov r8, r9
    mov r9, r10
    dec rcx
    cmp rcx, 1
    jg fibo_loop
    
    jmp print
zero_case:
    xor r10, r10
    jmp print
one_case:
    mov r10, 1
    jmp print
print:
    PRINTF64 `%d\n\x0`, r10

    xor rax, rax
    leave
    ret
