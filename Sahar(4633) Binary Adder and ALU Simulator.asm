
; =====================================================
; 8-BIT BINARY ADDER AND ALU SIMULATOR
; PROFESSIONAL EDITION
; 8086 ASSEMBLY LANGUAGE - EMU8086
; =====================================================

.model small
.stack 100h

.data

; ---------------- WELCOME SCREEN ----------------

msgTitle db 13,10
 db '================================================'
 db 13,10,'          BINARY ADDER & ALU SIMULATOR'
 db 13,10,'================================================'
 db 13,10,'          8-BIT ASSEMBLY PROJECT'
 db 13,10,'          COMPUTER ORGANIZATION'
 db 13,10,'================================================$'

; ---------------- MAIN MENU ----------------

menu db 13,10,13,10
 db '                 MAIN MENU'
 db 13,10,'------------------------------------------------'
 db 13,10,'  1. BINARY ADDITION'
 db 13,10,'  2. BINARY SUBTRACTION'
 db 13,10,'  3. LOGICAL AND'
 db 13,10,'  4. LOGICAL OR'
 db 13,10,'  5. LOGICAL XOR'
 db 13,10,'  6. LOGICAL NOT'
 db 13,10,'  0. EXIT PROGRAM'
 db 13,10,'------------------------------------------------'
 db 13,10,'  SELECT YOUR OPERATION: $'

; ---------------- OPERATION HEADINGS ----------------

headAdd db 13,10,13,10
 db '          ADDITION OPERATION'
 db 13,10,'================================================$'

headSub db 13,10,13,10
 db '          SUBTRACTION OPERATION'
 db 13,10,'================================================$'

headAnd db 13,10,13,10
 db '          LOGICAL AND OPERATION'
 db 13,10,'================================================$'

headOr db 13,10,13,10
 db '          LOGICAL OR OPERATION'
 db 13,10,'================================================$'

headXor db 13,10,13,10
 db '          LOGICAL XOR OPERATION'
 db 13,10,'================================================$'

headNot db 13,10,13,10
 db '          LOGICAL NOT OPERATION'
 db 13,10,'================================================$'

; ---------------- INPUT MESSAGES ----------------

msgA db 13,10,'  ENTER BINARY NUMBER A (8 BITS): $'
msgB db 13,10,'  ENTER BINARY NUMBER B (8 BITS): $'

msgInvalid db 13,10
 db '  ERROR: INVALID INPUT!'
 db 13,10,'  ENTER EXACTLY 8 BITS (0 OR 1).'
 db 13,10,'  TRY AGAIN: $'

; ---------------- DISPLAY MESSAGES ----------------

labelA db 13,10,'  INPUT A     : $'
labelB db 13,10,'  INPUT B     : $'

labelOperation db 13,10,'  OPERATION   : $'
labelResult db 13,10,13,10,'  RESULT      : $'

labelCarry db 13,10,'  CARRY       : $'
labelBorrow db 13,10,'  BORROW      : $'

labelStatus db 13,10,'  STATUS      : SUCCESS$'

msgFormulaAdd db 'A + B$'
msgFormulaSub db 'A - B$'
msgFormulaAnd db 'A AND B$'
msgFormulaOr db 'A OR B$'
msgFormulaXor db 'A XOR B$'
msgFormulaNot db 'NOT A$'

msgLine db 13,10
 db '------------------------------------------------'
 db 13,10,'$'

msgExit db 13,10,13,10
 db '================================================'
 db 13,10,'      THANK YOU FOR USING ALU SIMULATOR!'
 db 13,10,'          PROGRAM CLOSED SUCCESSFULLY'
 db 13,10,'================================================$'

msgChoice db 13,10,'  INVALID MENU OPTION! TRY AGAIN.$'

; ---------------- VARIABLES ----------------

A db ?
B db ?
result db ?

carryFlag db ?
borrowFlag db ?

; DOS buffered input: maximum 9 characters
; We accept exactly 8 binary characters

inputBuffer db 9,0,9 dup(0)

.code

; =====================================================
; PROGRAM START
; =====================================================

start:

 mov ax, @data
 mov ds, ax

 lea dx, msgTitle
 mov ah, 09h
 int 21h


; =====================================================
; MAIN MENU
; =====================================================

main_menu:

 lea dx, menu
 mov ah, 09h
 int 21h

 mov ah, 01h
 int 21h

 mov bl, al

 ; Consume Enter key
 mov ah, 01h
 int 21h

 cmp bl, '1'
 je addition

 cmp bl, '2'
 je subtraction

 cmp bl, '3'
 je and_operation

 cmp bl, '4'
 je or_operation

 cmp bl, '5'
 je xor_operation

 cmp bl, '6'
 je not_operation

 cmp bl, '0'
 je exit_program

 lea dx, msgChoice
 mov ah, 09h
 int 21h

 jmp main_menu


; =====================================================
; INPUT TWO NUMBERS
; =====================================================

get_two_numbers:

 lea dx, msgA
 mov ah, 09h
 int 21h

 call read_binary
 mov A, al

 lea dx, msgB
 mov ah, 09h
 int 21h

 call read_binary
 mov B, al

 ret


; =====================================================
; 1. ADDITION
; =====================================================

addition:

 call get_two_numbers

 mov al, A
 add al, B

 mov result, al

 mov carryFlag, '0'
 jnc add_done

 mov carryFlag, '1'

add_done:

 lea dx, headAdd
 mov ah, 09h
 int 21h

 call show_two_inputs

 lea dx, labelOperation
 mov ah, 09h
 int 21h

 lea dx, msgFormulaAdd
 mov ah, 09h
 int 21h

 call show_result

 lea dx, labelCarry
 mov ah, 09h
 int 21h

 mov dl, carryFlag
 mov ah, 02h
 int 21h

 call show_status

 jmp finish


; =====================================================
; 2. SUBTRACTION
; =====================================================

subtraction:

 call get_two_numbers

 mov al, A
 cmp al, B

 mov borrowFlag, '0'
 jae sub_done

 mov borrowFlag, '1'

sub_done:

 mov al, A
 sub al, B

 mov result, al

 lea dx, headSub
 mov ah, 09h
 int 21h

 call show_two_inputs

 lea dx, labelOperation
 mov ah, 09h
 int 21h

 lea dx, msgFormulaSub
 mov ah, 09h
 int 21h

 call show_result

 lea dx, labelBorrow
 mov ah, 09h
 int 21h

 mov dl, borrowFlag
 mov ah, 02h
 int 21h

 call show_status

 jmp finish


; =====================================================
; 3. LOGICAL AND
; =====================================================

and_operation:

 call get_two_numbers

 mov al, A
 and al, B

 mov result, al

 lea dx, headAnd
 mov ah, 09h
 int 21h

 call show_two_inputs

 lea dx, labelOperation
 mov ah, 09h
 int 21h

 lea dx, msgFormulaAnd
 mov ah, 09h
 int 21h

 call show_result
 call show_status

 jmp finish


; =====================================================
; 4. LOGICAL OR
; =====================================================

or_operation:

 call get_two_numbers

 mov al, A
 or al, B

 mov result, al

 lea dx, headOr
 mov ah, 09h
 int 21h

 call show_two_inputs

 lea dx, labelOperation
 mov ah, 09h
 int 21h

 lea dx, msgFormulaOr
 mov ah, 09h
 int 21h

 call show_result
 call show_status

 jmp finish


; =====================================================
; 5. LOGICAL XOR
; =====================================================

xor_operation:

 call get_two_numbers

 mov al, A
 xor al, B

 mov result, al

 lea dx, headXor
 mov ah, 09h
 int 21h

 call show_two_inputs

 lea dx, labelOperation
 mov ah, 09h
 int 21h

 lea dx, msgFormulaXor
 mov ah, 09h
 int 21h

 call show_result
 call show_status

 jmp finish


; =====================================================
; 6. LOGICAL NOT
; =====================================================

not_operation:

 lea dx, msgA
 mov ah, 09h
 int 21h

 call read_binary
 mov A, al

 mov al, A
 not al

 mov result, al

 lea dx, headNot
 mov ah, 09h
 int 21h

 call show_one_input

 lea dx, labelOperation
 mov ah, 09h
 int 21h

 lea dx, msgFormulaNot
 mov ah, 09h
 int 21h

 call show_result
 call show_status

 jmp finish


; =====================================================
; DISPLAY TWO INPUTS
; =====================================================

show_two_inputs:

 lea dx, labelA
 mov ah, 09h
 int 21h

 mov al, A
 call print_binary

 lea dx, labelB
 mov ah, 09h
 int 21h

 mov al, B
 call print_binary

 ret


; =====================================================
; DISPLAY ONE INPUT
; =====================================================

show_one_input:

 lea dx, labelA
 mov ah, 09h
 int 21h

 mov al, A
 call print_binary

 ret


; =====================================================
; DISPLAY RESULT
; =====================================================

show_result:

 lea dx, labelResult
 mov ah, 09h
 int 21h

 mov al, result
 call print_binary

 ret


; =====================================================
; DISPLAY SUCCESS STATUS
; =====================================================

show_status:

 lea dx, labelStatus
 mov ah, 09h
 int 21h

 lea dx, msgLine
 mov ah, 09h
 int 21h

 ret


; =====================================================
; READ EXACTLY 8 BINARY BITS
; =====================================================

read_binary proc near

read_again:

 mov byte ptr inputBuffer+1, 0

 lea dx, inputBuffer
 mov ah, 0Ah
 int 21h

 ; Exactly 8 characters required

 cmp byte ptr inputBuffer+1, 8
 jne invalid_input

 xor bx, bx

 lea si, inputBuffer+2
 mov cx, 8

convert_loop:

 mov al, [si]

 cmp al, '0'
 je zero_bit

 cmp al, '1'
 jne invalid_input

 shl bl, 1
 inc bl

 jmp next_bit

zero_bit:

 shl bl, 1

next_bit:

 inc si
 loop convert_loop

 mov al, bl

 ret

invalid_input:

 lea dx, msgInvalid
 mov ah, 09h
 int 21h

 jmp read_again

read_binary endp


; =====================================================
; DISPLAY 8-BIT BINARY RESULT
; =====================================================

print_binary proc near

 mov bl, al
 mov cx, 8

print_loop:

 shl bl, 1

 jc print_one

 mov dl, '0'
 jmp print_character

print_one:

 mov dl, '1'

print_character:

 mov ah, 02h
 int 21h

 loop print_loop

 ret

print_binary endp


; =====================================================
; RETURN TO MAIN MENU
; =====================================================

finish:

 jmp main_menu


; =====================================================
; EXIT PROGRAM
; =====================================================

exit_program:

 lea dx, msgExit
 mov ah, 09h
 int 21h

 mov ah, 4Ch
 int 21h

end start
