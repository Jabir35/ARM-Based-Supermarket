
        AREA    QUEUE_CODE, CODE, READONLY

        EXPORT  init_queue
        EXPORT  enqueue
        EXPORT  dequeue

; =========================================
; MODULE 2: CIRCULAR SCAN QUEUE
; Queue base address = 0x20002000
; Queue size = 16 words
;
; enqueue:
;   Input:  R0 = SKU
;   Output: R0 = 0 success, 1 full
;
; dequeue:
;   Output: R0 = 0 success, 1 empty
;           R1 = dequeued SKU
; =========================================


; -----------------------------------------
; Initialize queue
; -----------------------------------------

init_queue

        LDR     R1, =HEAD
        MOV     R2, #0
        STR     R2, [R1]

        LDR     R1, =TAIL
        STR     R2, [R1]

        LDR     R1, =QUEUE_FULL
        STR     R2, [R1]

        LDR     R1, =QUEUE_EMPTY
        STR     R2, [R1]

        BX      LR


; -----------------------------------------
; ENQUEUE
; -----------------------------------------

enqueue

        MOV     R3, R0              ; Preserve incoming SKU

        LDR     R1, =HEAD
        LDR     R1, [R1]            ; R1 = HEAD

        LDR     R2, =TAIL
        LDR     R2, [R2]            ; R2 = TAIL

        ADD     R12, R2, #1
        AND     R12, R12, #15       ; Wrap next TAIL

        CMP     R12, R1
        BEQ     enqueue_full

        ; Calculate queue[TAIL] address

        LDR     R1, =0x20002000
        ADD     R1, R1, R2, LSL #2

        STR     R3, [R1]            ; Store SKU

        ; Update TAIL

        LDR     R1, =TAIL
        STR     R12, [R1]

        MOV     R0, #0              ; Success
        BX      LR


enqueue_full

        LDR     R1, =QUEUE_FULL
        MOV     R2, #1
        STR     R2, [R1]

        MOV     R0, #1              ; Queue full
        BX      LR


; -----------------------------------------
; DEQUEUE
; -----------------------------------------

dequeue

        LDR     R1, =HEAD
        LDR     R2, [R1]            ; R2 = HEAD

        LDR     R3, =TAIL
        LDR     R3, [R3]            ; R3 = TAIL

        CMP     R2, R3
        BEQ     dequeue_empty

        ; Calculate queue[HEAD] address

        LDR     R3, =0x20002000
        ADD     R3, R3, R2, LSL #2

        LDR     R3, [R3]            ; Read SKU

        ; Update HEAD

        ADD     R2, R2, #1
        AND     R2, R2, #15

        LDR     R1, =HEAD
        STR     R2, [R1]

        MOV     R1, R3              ; Return SKU in R1
        MOV     R0, #0              ; Success
        BX      LR


dequeue_empty

        LDR     R1, =QUEUE_EMPTY
        MOV     R2, #1
        STR     R2, [R1]

        MOV     R0, #1              ; Queue empty
        BX      LR


; =========================================
; QUEUE METADATA
; =========================================

        AREA    QUEUE_DATA, DATA, READWRITE
        ALIGN

HEAD        DCD     0
TAIL        DCD     0
QUEUE_FULL  DCD     0
QUEUE_EMPTY DCD     0

        END
