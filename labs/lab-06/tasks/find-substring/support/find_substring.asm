; SPDX-License-Identifier: BSD-3-Clause

; %include "printf64.asm"

section .data
source_text: db "ABCABCBABCBABCBBBABABBCBABCBAAACCCB", 0 ; DO NOT MODIFY THIS LINE EXCEPT FOR THE STRING IN QUOTES
substring: db "BABC", 0 ; DO NOT MODIFY THIS LINE EXCEPT FOR THE STRING IN QUOTES

print_format: db "Substring found at index: %d", 10, 0

section .text
extern printf
global main
main:
    push rbp
    mov rbp, rsp

    ; TODO: Print the start indices for all occurrences of the substring in source_text
    lea r8, [source_text]
    xor rcx, rcx
global_while_start:
    cmp byte [r8], 0
    je global_while_end

    mov r10, r8
    lea r9, [substring]
check_while_start:
    cmp byte [r10], 0
    je check_while_end
    cmp byte [r9], 0
    je check_while_end
    movzx rax, byte [r10]
    movzx rbx, byte [r9]
    cmp rax, rbx
    jne check_while_end
    inc r10
    inc r9
    jmp check_while_start
check_while_end:
    inc r8
    inc rcx
    cmp byte [r9], 0
    jne global_while_start
print_moment:
    push r8
    push rcx

    mov rsi, rcx
    dec rsi
    lea rdi, [print_format]
    call printf
   
    pop rcx
    pop r8
    jmp global_while_start
global_while_end:
    leave
    ret
