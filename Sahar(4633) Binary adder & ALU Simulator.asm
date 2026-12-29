

; =====================================================
;       BINARY ADDER & ALU SIMULATOR
;              8-BIT + 16-BIT
;          PROFESSIONAL FINAL VERSION
;              8086 ASSEMBLY
;                 EMU8086
; =====================================================

.model small
.stack 100h

.data

; ---------------- TITLE ----------------

msgTitle db 13,10
         db '========================================',13,10
         db '       BINARY ADDER & ALU SIMULATOR',13,10
         db '========================================',13,10,'$'

; ---------------- MODE MENU ----------------

modeMenu db 13,10,'========== SELECT MODE ==========',13,10
         db '1. 8-BIT MODE',13,10
         db '2. 16-BIT MODE',13,10
         db '0. EXIT',13,10
         db 'Select: $'

msg8 db 13,10,'8-BIT MODE SELECTED!',13,10,'$'
msg16 db 13,10,'16-BIT MODE SELECTED!',13,10,'$'

; ---------------- MAIN MENU ----------------

mainMenu db 13,10
         db '========== MAIN MENU ==========',13,10
         db '1. ADDITION',13,10
         db '2. SUBTRACTION',13,10
         db '3. LOGICAL AND',13,10
         db '4. LOGICAL OR',13,10
         db '5. LOGICAL XOR',13,10
         db '6. LOGICAL XNOR',13,10
         db '7. LOGICAL NOT',13,10
         db '8. LOGICAL NAND',13,10
         db '9. LOGICAL NOR',13,10
         db '0. CHANGE MODE',13,10
         db 'Select operation: $'

; ---------------- INPUT MESSAGES ----------------

inputMsg db 13,10,'Enter binary number: $'

invalidMsg db 13,10
           db 'INVALID INPUT! TRY AGAIN.',13,10
           db 'ONLY 0 AND 1 ARE ALLOWED.',13,10,'$'

; ---------------- RESULT PANEL ----------------

panelTitle db 13,10
           db '========================================',13,10
           db '             ALU RESULT PANEL',13,10
           db '========================================',13,10,'$'

modeLabel db 13,10,'OPERATING MODE  : $'
opLabel db 13,10,'SELECTED OP     : $'
resultLabel db 13,10,'BINARY RESULT   : $'

carryLabel db 13,10,'CARRY FLAG (CF) : $'
borrowLabel db 13,10,'BORROW STATUS   : $'
zeroLabel db 13,10,'ZERO STATUS (ZF): $'
signLabel db 13,10,'SIGN STATUS (SF): $'

yesMsg db 'YES$'
noMsg db 'NO$'
naMsg db 'N/A$'

positiveMsg db 'POSITIVE$'
negativeMsg db 'NEGATIVE$'
zeroMsg db 'ZERO$'
nonZeroMsg db 'NON-ZERO$'

eightMsg db '8-BIT$'
sixteenMsg db '16-BIT$'

; ---------------- OPERATION NAMES ----------------

opAdd db 'ADDITION$'
opSub db 'SUBTRACTION$'
opAnd db 'LOGICAL AND$'
opOr db 'LOGICAL OR$'
opXor db 'LOGICAL XOR$'
opXnor db 'LOGICAL XNOR$'
opNot db 'LOGICAL NOT$'
opNand db 'LOGICAL NAND$'
opNor db 'LOGICAL NOR$'

successMsg db 13,10,13,10
           db 'OPERATION COMPLETED SUCCESSFULLY!',13,10,'$'

lineMsg db 13,10
        db '========================================',13,10,'$'

errorMsg db 13,10,'INVALID CHOICE! TRY AGAIN.',13,10,'$'

exitMsg db 13,10,13,10
        db 'THANK YOU FOR USING ALU SIMULATOR!',13,10,'$'


; ---------------- VARIABLES ----------------

numA dw 0
numB dw 0
result dw 0

bitCount dw 8

inputVal dw 0
inputCount dw 0
inputBad db 0

choice db 0
opCode db 0

carryFlag db 0
borrowFlag db 0
zeroFlag db 0
signFlag db 0


.code

; =====================================================
; MAIN PROGRAM
; =====================================================

main proc

    mov ax,@data
    mov ds,ax

    mov ah,09h
    lea dx,msgTitle
    int 21h


; =====================================================
; MODE SELECTION
; =====================================================

MODE_SELECTION:

    mov ah,09h
    lea dx,modeMenu
    int 21h

    mov ah,01h
    int 21h
    mov choice,al

    mov ah,01h
    int 21h

    cmp choice,'0'
    je EXIT_PROGRAM

    cmp choice,'1'
    je SET_8BIT

    cmp choice,'2'
    je SET_16BIT

    jmp INVALID_MODE


SET_8BIT:

    mov bitCount,8

    mov ah,09h
    lea dx,msg8
    int 21h

    jmp MAIN_MENU


SET_16BIT:

    mov bitCount,16

    mov ah,09h
    lea dx,msg16
    int 21h

    jmp MAIN_MENU


INVALID_MODE:

    mov ah,09h
    lea dx,errorMsg
    int 21h

    jmp MODE_SELECTION


; =====================================================
; MAIN MENU
; =====================================================

MAIN_MENU:

    mov ah,09h
    lea dx,mainMenu
    int 21h

    mov ah,01h
    int 21h
    mov choice,al

    mov ah,01h
    int 21h

    cmp choice,'0'
    je MODE_SELECTION

    cmp choice,'1'
    je DO_ADD

    cmp choice,'2'
    je DO_SUB

    cmp choice,'3'
    je DO_AND

    cmp choice,'4'
    je DO_OR

    cmp choice,'5'
    je DO_XOR

    cmp choice,'6'
    je DO_XNOR

    cmp choice,'7'
    je DO_NOT

    cmp choice,'8'
    je DO_NAND

    cmp choice,'9'
    je DO_NOR

    jmp INVALID_OPERATION


INVALID_OPERATION:

    mov ah,09h
    lea dx,errorMsg
    int 21h

    jmp MAIN_MENU


; =====================================================
; 1. ADDITION
; =====================================================

DO_ADD:

    mov opCode,1

    call get_two_numbers

    mov carryFlag,0
    mov borrowFlag,0

    mov ax,numA
    mov bx,numB

    cmp bitCount,8
    je ADD_8

    add ax,bx

    jnc ADD_DONE

    mov carryFlag,1

    jmp ADD_DONE


ADD_8:

    add al,bl

    jnc ADD8_DONE

    mov carryFlag,1

ADD8_DONE:

    mov ah,0


ADD_DONE:

    mov result,ax

    call show_result

    jmp OPERATION_DONE


; =====================================================
; 2. SUBTRACTION
; =====================================================

DO_SUB:

    mov opCode,2

    call get_two_numbers

    mov borrowFlag,0
    mov carryFlag,0

    mov ax,numA
    mov bx,numB

    cmp bitCount,8
    je SUB_8

    cmp ax,bx
    jae SUB16_DONE

    mov borrowFlag,1

SUB16_DONE:

    mov ax,numA
    mov bx,numB

    sub ax,bx

    jmp SUB_DONE


SUB_8:

    cmp al,bl
    jae SUB8_DONE

    mov borrowFlag,1

SUB8_DONE:

    mov ax,numA
    mov bx,numB

    sub al,bl

    mov ah,0


SUB_DONE:

    mov result,ax

    call show_result

    jmp OPERATION_DONE


; =====================================================
; 3. LOGICAL AND
; =====================================================

DO_AND:

    mov opCode,3

    call get_two_numbers

    mov ax,numA
    mov bx,numB

    cmp bitCount,8
    je AND_8

    and ax,bx
    jmp AND_DONE

AND_8:

    and al,bl
    mov ah,0

AND_DONE:

    mov result,ax

    mov carryFlag,0
    mov borrowFlag,0

    call show_result

    jmp OPERATION_DONE


; =====================================================
; 4. LOGICAL OR
; =====================================================

DO_OR:

    mov opCode,4

    call get_two_numbers

    mov ax,numA
    mov bx,numB

    cmp bitCount,8
    je OR_8

    or ax,bx
    jmp OR_DONE

OR_8:

    or al,bl
    mov ah,0

OR_DONE:

    mov result,ax

    mov carryFlag,0
    mov borrowFlag,0

    call show_result

    jmp OPERATION_DONE


; =====================================================
; 5. LOGICAL XOR
; =====================================================

DO_XOR:

    mov opCode,5

    call get_two_numbers

    mov ax,numA
    mov bx,numB

    cmp bitCount,8
    je XOR_8

    xor ax,bx
    jmp XOR_DONE

XOR_8:

    xor al,bl
    mov ah,0

XOR_DONE:

    mov result,ax

    mov carryFlag,0
    mov borrowFlag,0

    call show_result

    jmp OPERATION_DONE


; =====================================================
; 6. LOGICAL XNOR
; =====================================================

DO_XNOR:

    mov opCode,6

    call get_two_numbers

    mov ax,numA
    mov bx,numB

    cmp bitCount,8
    je XNOR_8

    xor ax,bx
    not ax

    jmp XNOR_DONE

XNOR_8:

    xor al,bl
    not al

    mov ah,0

XNOR_DONE:

    mov result,ax

    mov carryFlag,0
    mov borrowFlag,0

    call show_result

    jmp OPERATION_DONE


; =====================================================
; 7. LOGICAL NOT
; =====================================================

DO_NOT:

    mov opCode,7

    call read_binary

    mov numA,ax

    cmp bitCount,8
    je NOT_8

    not ax

    jmp NOT_DONE

NOT_8:

    not al
    mov ah,0

NOT_DONE:

    mov result,ax

    mov carryFlag,0
    mov borrowFlag,0

    call show_result

    jmp OPERATION_DONE


; =====================================================
; 8. LOGICAL NAND
; =====================================================

DO_NAND:

    mov opCode,8

    call get_two_numbers

    mov ax,numA
    mov bx,numB

    cmp bitCount,8
    je NAND_8

    and ax,bx
    not ax

    jmp NAND_DONE

NAND_8:

    and al,bl
    not al

    mov ah,0

NAND_DONE:

    mov result,ax

    mov carryFlag,0
    mov borrowFlag,0

    call show_result

    jmp OPERATION_DONE


; =====================================================
; 9. LOGICAL NOR
; =====================================================

DO_NOR:

    mov opCode,9

    call get_two_numbers

    mov ax,numA
    mov bx,numB

    cmp bitCount,8
    je NOR_8

    or ax,bx
    not ax

    jmp NOR_DONE

NOR_8:

    or al,bl
    not al

    mov ah,0

NOR_DONE:

    mov result,ax

    mov carryFlag,0
    mov borrowFlag,0

    call show_result

    jmp OPERATION_DONE


; =====================================================
; RETURN TO MAIN MENU
; =====================================================

OPERATION_DONE:

    mov ah,09h
    lea dx,successMsg
    int 21h

    jmp MAIN_MENU


; =====================================================
; EXIT PROGRAM
; =====================================================

EXIT_PROGRAM:

    mov ah,09h
    lea dx,exitMsg
    int 21h

    mov ax,4C00h
    int 21h

main endp


; =====================================================
; PROCEDURE: GET TWO NUMBERS
; =====================================================

get_two_numbers proc near

    call read_binary
    mov numA,ax

    call read_binary
    mov numB,ax

    ret

get_two_numbers endp


; =====================================================
; PROCEDURE: READ BINARY
; AUTOMATIC STOP AFTER 8 OR 16 BITS
; =====================================================

read_binary proc near

READ_AGAIN:

    mov ah,09h
    lea dx,inputMsg
    int 21h

    mov inputVal,0
    mov inputCount,0
    mov inputBad,0

READ_CHAR:

    mov ah,08h
    int 21h

    cmp al,13
    je INVALID_INPUT

    ; Display entered character

    mov dl,al
    mov ah,02h
    int 21h

    inc inputCount

    cmp al,'0'
    je VALID_ZERO

    cmp al,'1'
    je VALID_ONE

    ; Invalid character

    mov inputBad,1
    shl inputVal,1

    jmp CHECK_LENGTH


VALID_ZERO:

    shl inputVal,1

    jmp CHECK_LENGTH


VALID_ONE:

    shl inputVal,1
    inc inputVal

    jmp CHECK_LENGTH


CHECK_LENGTH:

    mov ax,inputCount
    cmp ax,bitCount

    jb READ_CHAR

    ; Automatic stop

    mov dl,13
    mov ah,02h
    int 21h

    mov dl,10
    mov ah,02h
    int 21h

    cmp inputBad,1
    je INVALID_INPUT

    mov ax,inputVal

    ret


INVALID_INPUT:

    mov ah,09h
    lea dx,invalidMsg
    int 21h

    jmp READ_AGAIN

read_binary endp


; =====================================================
; PROCEDURE: SHOW RESULT PANEL
; =====================================================

show_result proc near

    ; Calculate zero status

    mov zeroFlag,0

    mov ax,result
    cmp ax,0
    jne CHECK_SIGN

    mov zeroFlag,1


CHECK_SIGN:

    mov signFlag,0

    mov ax,result

    cmp bitCount,8
    je CHECK_SIGN_8

    test ax,8000h
    jz DISPLAY_PANEL

    mov signFlag,1

    jmp DISPLAY_PANEL


CHECK_SIGN_8:

    test al,80h
    jz DISPLAY_PANEL

    mov signFlag,1


DISPLAY_PANEL:

    mov ah,09h
    lea dx,panelTitle
    int 21h


; MODE DISPLAY

    mov ah,09h
    lea dx,modeLabel
    int 21h

    cmp bitCount,8
    je DISPLAY_8

    mov ah,09h
    lea dx,sixteenMsg
    int 21h

    jmp DISPLAY_OPERATION


DISPLAY_8:

    mov ah,09h
    lea dx,eightMsg
    int 21h


; OPERATION DISPLAY

DISPLAY_OPERATION:

    mov ah,09h
    lea dx,opLabel
    int 21h

    cmp opCode,1
    je PRINT_ADD

    cmp opCode,2
    je PRINT_SUB

    cmp opCode,3
    je PRINT_AND

    cmp opCode,4
    je PRINT_OR

    cmp opCode,5
    je PRINT_XOR

    cmp opCode,6
    je PRINT_XNOR

    cmp opCode,7
    je PRINT_NOT

    cmp opCode,8
    je PRINT_NAND

    cmp opCode,9
    je PRINT_NOR


PRINT_ADD:

    mov ah,09h
    lea dx,opAdd
    int 21h

    jmp DISPLAY_BINARY


PRINT_SUB:

    mov ah,09h
    lea dx,opSub
    int 21h

    jmp DISPLAY_BINARY


PRINT_AND:

    mov ah,09h
    lea dx,opAnd
    int 21h

    jmp DISPLAY_BINARY


PRINT_OR:

    mov ah,09h
    lea dx,opOr
    int 21h

    jmp DISPLAY_BINARY


PRINT_XOR:

    mov ah,09h
    lea dx,opXor
    int 21h

    jmp DISPLAY_BINARY


PRINT_XNOR:

    mov ah,09h
    lea dx,opXnor
    int 21h

    jmp DISPLAY_BINARY


PRINT_NOT:

    mov ah,09h
    lea dx,opNot
    int 21h

    jmp DISPLAY_BINARY


PRINT_NAND:

    mov ah,09h
    lea dx,opNand
    int 21h

    jmp DISPLAY_BINARY


PRINT_NOR:

    mov ah,09h
    lea dx,opNor
    int 21h


; RESULT DISPLAY

DISPLAY_BINARY:

    mov ah,09h
    lea dx,resultLabel
    int 21h

    mov ax,result
    call print_binary


; CARRY STATUS

    mov ah,09h
    lea dx,carryLabel
    int 21h

    cmp opCode,1
    jne CARRY_NA

    cmp carryFlag,1
    je CARRY_YES

    mov ah,09h
    lea dx,noMsg
    int 21h

    jmp BORROW_STATUS


CARRY_YES:

    mov ah,09h
    lea dx,yesMsg
    int 21h

    jmp BORROW_STATUS


CARRY_NA:

    mov ah,09h
    lea dx,naMsg
    int 21h


; BORROW STATUS

BORROW_STATUS:

    mov ah,09h
    lea dx,borrowLabel
    int 21h

    cmp opCode,2
    jne BORROW_NA

    cmp borrowFlag,1
    je BORROW_YES

    mov ah,09h
    lea dx,noMsg
    int 21h

    jmp ZERO_STATUS


BORROW_YES:

    mov ah,09h
    lea dx,yesMsg
    int 21h

    jmp ZERO_STATUS


BORROW_NA:

    mov ah,09h
    lea dx,naMsg
    int 21h


; ZERO STATUS

ZERO_STATUS:

    mov ah,09h
    lea dx,zeroLabel
    int 21h

    cmp zeroFlag,1
    je ZERO_YES

    mov ah,09h
    lea dx,nonZeroMsg
    int 21h

    jmp SIGN_STATUS


ZERO_YES:

    mov ah,09h
    lea dx,zeroMsg
    int 21h


; SIGN STATUS

SIGN_STATUS:

    mov ah,09h
    lea dx,signLabel
    int 21h

    cmp signFlag,1
    je SIGN_NEGATIVE

    mov ah,09h
    lea dx,positiveMsg
    int 21h

    jmp PANEL_END


SIGN_NEGATIVE:

    mov ah,09h
    lea dx,negativeMsg
    int 21h


PANEL_END:

    mov ah,09h
    lea dx,lineMsg
    int 21h

    ret

show_result endp


; =====================================================
; PROCEDURE: PRINT BINARY RESULT
; =====================================================

print_binary proc near

    mov bx,ax
    mov cx,bitCount

PRINT_LOOP:

    shl bx,1

    mov dl,'0'

    jnc PRINT_BIT

    mov dl,'1'

PRINT_BIT:

    mov ah,02h
    int 21h

    loop PRINT_LOOP

    ret

print_binary endp


; =====================================================
; END OF PROGRAM
; =====================================================

end main
