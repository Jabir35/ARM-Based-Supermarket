        AREA    MY_CODE, CODE, READONLY
        EXPORT  init_products

; =========================================
; MODULE 1: PRODUCT INITIALIZATION
; Each record = 24 bytes
; =========================================

init_products

        LDR     R0, =ITEM

; -------- PRODUCT 1 --------
        LDR     R1, =1001
        STR     R1, [R0, #0]

        LDR     R1, =NAME_RICE
        STR     R1, [R0, #4]

        LDR     R1, =5000
        STR     R1, [R0, #8]

        MOV     R1, #25
        STRH    R1, [R0, #12]

        MOV     R1, #5
        STRH    R1, [R0, #14]

        MOV     R1, #1
        STRB    R1, [R0, #16]

        MOV     R1, #1
        STRB    R1, [R0, #17]

        MOV     R1, #0
        STR     R1, [R0, #20]


; -------- PRODUCT 2 --------
        ADD     R0, R0, #24

        LDR     R1, =1017
        STR     R1, [R0, #0]

        LDR     R1, =NAME_OIL
        STR     R1, [R0, #4]

        LDR     R1, =18000
        STR     R1, [R0, #8]

        MOV     R1, #20
        STRH    R1, [R0, #12]

        MOV     R1, #4
        STRH    R1, [R0, #14]

        MOV     R1, #2
        STRB    R1, [R0, #16]

        MOV     R1, #1
        STRB    R1, [R0, #17]

        MOV     R1, #0
        STR     R1, [R0, #20]


; -------- PRODUCT 3 --------
        ADD     R0, R0, #24

        LDR     R1, =1033
        STR     R1, [R0, #0]

        LDR     R1, =NAME_SUGAR
        STR     R1, [R0, #4]

        LDR     R1, =6500
        STR     R1, [R0, #8]

        MOV     R1, #30
        STRH    R1, [R0, #12]

        MOV     R1, #6
        STRH    R1, [R0, #14]

        MOV     R1, #1
        STRB    R1, [R0, #16]

        MOV     R1, #0
        STRB    R1, [R0, #17]

        MOV     R1, #0
        STR     R1, [R0, #20]


; -------- PRODUCT 4 --------
        ADD     R0, R0, #24

        LDR     R1, =2004
        STR     R1, [R0, #0]

        LDR     R1, =NAME_MILK
        STR     R1, [R0, #4]

        LDR     R1, =9000
        STR     R1, [R0, #8]

        MOV     R1, #15
        STRH    R1, [R0, #12]

        MOV     R1, #5
        STRH    R1, [R0, #14]

        MOV     R1, #1
        STRB    R1, [R0, #16]

        MOV     R1, #1
        STRB    R1, [R0, #17]

        MOV     R1, #0
        STR     R1, [R0, #20]


; -------- PRODUCT 5 --------
        ADD     R0, R0, #24

        LDR     R1, =2020
        STR     R1, [R0, #0]

        LDR     R1, =NAME_BREAD
        STR     R1, [R0, #4]

        LDR     R1, =5000
        STR     R1, [R0, #8]

        MOV     R1, #12
        STRH    R1, [R0, #12]

        MOV     R1, #4
        STRH    R1, [R0, #14]

        MOV     R1, #1
        STRB    R1, [R0, #16]

        MOV     R1, #0
        STRB    R1, [R0, #17]

        MOV     R1, #0
        STR     R1, [R0, #20]


; -------- PRODUCT 6 --------
        ADD     R0, R0, #24

        LDR     R1, =3005
        STR     R1, [R0, #0]

        LDR     R1, =NAME_SOAP
        STR     R1, [R0, #4]

        LDR     R1, =12000
        STR     R1, [R0, #8]

        MOV     R1, #18
        STRH    R1, [R0, #12]

        MOV     R1, #5
        STRH    R1, [R0, #14]

        MOV     R1, #2
        STRB    R1, [R0, #16]

        MOV     R1, #1
        STRB    R1, [R0, #17]

        MOV     R1, #0
        STR     R1, [R0, #20]


; -------- PRODUCT 7 --------
        ADD     R0, R0, #24

        LDR     R1, =3021
        STR     R1, [R0, #0]

        LDR     R1, =NAME_TEA
        STR     R1, [R0, #4]

        LDR     R1, =25000
        STR     R1, [R0, #8]

        MOV     R1, #10
        STRH    R1, [R0, #12]

        MOV     R1, #3
        STRH    R1, [R0, #14]

        MOV     R1, #2
        STRB    R1, [R0, #16]

        MOV     R1, #0
        STRB    R1, [R0, #17]

        MOV     R1, #0
        STR     R1, [R0, #20]


; -------- PRODUCT 8 --------
        ADD     R0, R0, #24

        LDR     R1, =4010
        STR     R1, [R0, #0]

        LDR     R1, =NAME_BISCUITS
        STR     R1, [R0, #4]

        LDR     R1, =3000
        STR     R1, [R0, #8]

        MOV     R1, #40
        STRH    R1, [R0, #12]

        MOV     R1, #8
        STRH    R1, [R0, #14]

        MOV     R1, #1
        STRB    R1, [R0, #16]

        MOV     R1, #1
        STRB    R1, [R0, #17]

        MOV     R1, #0
        STR     R1, [R0, #20]

        BX      LR


; =========================================
; PRODUCT NAMES (NULL-TERMINATED STRINGS)
; =========================================

        AREA    PRODUCT_NAMES, DATA, READONLY

NAME_RICE       DCB "Rice", 0
NAME_OIL        DCB "Oil", 0
NAME_SUGAR      DCB "Sugar", 0
NAME_MILK       DCB "Milk", 0
NAME_BREAD      DCB "Bread", 0
NAME_SOAP       DCB "Soap", 0
NAME_TEA        DCB "Tea", 0
NAME_BISCUITS   DCB "Biscuits", 0



; =========================================
; PRODUCT RECORD ARRAY
; 8 records x 24 bytes = 192 bytes
; =========================================

        AREA    MY_DATA, DATA, READWRITE
		ALIGN
ITEM    SPACE   192

        END
