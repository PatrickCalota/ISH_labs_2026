; SPDX-License-Identifier: BSD-3-Clause

%include "printf64.asm"

%define ARRAY_SIZE 10

section .bss
    array3: resw 10

section .data
    array1: db 27, 35, 46, 14, 17, 29, 37, 104, 135, 124
    array2: db 15, 38, 44, 20, 17, 33, 78, 143, 132, 16

section .text
extern printf
global main

main:
    push rbp
    mov rbp, rsp
    
    xor rcx, rcx
while_start:
    cmp rcx, ARRAY_SIZE
    je while_end
    mov al, [array1 + 1 * rcx]
    mov ah, [array2 + 1 * rcx]
    mul ah
    mov word [array3 + 2 * rcx], ax
    inc rcx
    jmp while_start
while_end:
   
    PRINTF64 `The array that results from the product of the corresponding elements in array1 and array2 is:\n\x0`
    xor rcx, rcx
print_start:
    cmp rcx, ARRAY_SIZE
    je print_end
    mov rax, [array3 + 2 * rcx]
    PRINTF64 `%hd `, rax
    inc rcx
    jmp print_start
print_end:

    PRINTF64 `\n\x0`
    leave
    ret
