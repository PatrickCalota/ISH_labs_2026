; SPDX-License-Identifier: BSD-3-Clause

%include "printf64.asm"

struc my_struct
    int_x: resb 4
    char_y: resb 1
    string_s: resb 32
endstruc

section .data
    sample_obj:
        istruc my_struct
            at int_x, dd 1000
            at char_y, db 'a'
            at string_s, db 'My string is better than yours', 0
        iend

    new_int dd 2000
    new_char db 'b'
    new_string db 'Are you sure?', 0

section .text
extern printf
global main

main:
    push rbp
    mov rbp, rsp

    ; Print all three values (int_x, char_y, string_s) from sample_obj.
    ; Hint: use "lea reg, [base + offset]" to save the result of
    ; "base + offset" into register "reg".
    movsxd rax, dword [sample_obj + int_x]
    PRINTF64 `int_x: %d\n\x0`, rax
    movzx rax, byte [sample_obj + char_y]
    PRINTF64 `char_y: %c\n\x0`, rax
    lea rax, [sample_obj + string_s]
    PRINTF64 `string_s: %s\n\x0`, rax
    ; TODO: write the equivalent of "sample_obj->int_x = new_int".
    movsxd rax, dword [new_int]
    mov dword [sample_obj + int_x], eax
    movsxd rax, [sample_obj + int_x]
    PRINTF64 `int_x: %d\n\x0`, rax
    
    movzx rax, byte [new_char]
    mov byte [sample_obj + char_y], al
    mov al, byte [sample_obj + char_y]
    PRINTF64 `char_y: %c\n\x0`, rax
    
    lea r8, [sample_obj + string_s]
    lea r9, [new_string]
    
keep_calm_and_copy:
    mov al, byte [r9]
    mov byte [r8], al
    inc r8
    inc r9
    cmp al, 0
    jne keep_calm_and_copy

    lea rax, [sample_obj + string_s]
    PRINTF64 `string_s: %s\n\x0`, rax

    ; TODO: write the equivalent of "sample_obj->char_y = new_char".

    ; TODO: write the equivalent of "strcpy(sample_obj->string_s, new_string)".

    ; TODO: print all three values again to validate the results of the
    ; three set operations above.

    xor rax, rax
    leave
    ret
