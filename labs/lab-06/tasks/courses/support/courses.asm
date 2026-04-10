; SPDX-License-Identifier: BSD-3-Clause

; %include "printf64.asm"

extern printf

section .bss
	; the structure for a student
	struc student_t
		name:   resb	10	; char[10] - student name
		id_course:	resq	1	; integer - the id of the course where a student is assigned
		check:	resd	1	; "bool" - check if the student is assigned to any course
	endstruc

    ; the structure for a course
	struc course_t
		id:	resq	1	; id = index in courses (the list of courses)
		name_course:   resb	15	; char[10] - the name of the course
	endstruc

section .data
    unassigned:		db "Student unassigned :(", 0
	v_students_count:    dq 5
    v_courses_count:    dq 3
    
    format_name db "%s ---- ", 0
    format_class db "%s", 10,  0
    input_str db "The student list is", 0

    students:
		istruc student_t
			at name,	db "Vlad", 0
			at id_course,		dq 0
			at check,	dd 1
		iend

		istruc student_t
			at name,	db "Andrew", 0
			at id_course,		dq 1
			at check,	dd 1
		iend

		istruc student_t
			at name,	db "Kim", 0
			at id_course,		dq 1
			at check,	dd 1
		iend

		istruc student_t
			at name,	db "George", 0
			at id_course,		dq 2
			at check,	dd 1
		iend

		istruc student_t
			at name,	db "Kate", 0
			at id_course,		dq 0
			at check,	dd 0
		iend

    courses:
		istruc course_t
			at id,	dq 0
			at name_course,	db "Assembly", 0
		iend

		istruc course_t
			at id,	dq 1
			at name_course,	db "Linear Algebra", 0
		iend

		istruc course_t
			at id,   dq 2
			at name_course,	db "Physics", 0
		iend

section .text
global main

main:
	push rbp
	mov rbp, rsp
        
        mov rdi, format_class
        mov rsi, input_str 
        call printf
		
        lea r8, [students]
        xor rcx, rcx
        
while_start:
        cmp rcx, qword [v_students_count]
        je while_end

        mov rax, rcx           
        imul rax, student_t_size         
        lea r8, [students + rax]         

        push r8
        push rcx
        lea rdi, [format_name]           
        lea rsi, [r8 + name]             
        xor rax, rax                     
        call printf
        pop rcx
        pop r8

        cmp dword [r8 + check], 0
        je print_unassigned         

print_assigned:
        mov rax, qword [r8 + id_course] 
        imul rax, course_t_size          

        push r8
        push rcx
        lea rdi, [format_class]
      
        lea rsi, [courses + rax + name_course] 
        xor rax, rax
        call printf
        pop rcx
        pop r8
        
        jmp next_student      

print_unassigned:
       
        push r8
        push rcx
        lea rdi, [format_class]
        lea rsi, [unassigned]          
        xor rax, rax
        call printf
        pop rcx
        pop r8

next_student:
        inc rcx
        jmp while_start

while_end:
        leave
        ret
