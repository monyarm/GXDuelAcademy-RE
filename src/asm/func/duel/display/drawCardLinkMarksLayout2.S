.file "drawCardLinkMarksLayout2.S"
.thumb
DrawCardLinkMarksLayout2:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #44
    bl	GetCursorPlace
    lsl	r4, r0, #16
    lsr	r0, r4, #16
    str	r0, [sp, #0]
    bl	GetCardAtPlace
    str	r0, [sp, #4]
    movs	r1, #0
    str	r1, [sp, #12]
    movs	r2, #0
    str	r2, [sp, #16]
    movs	r0, #127
    ldr	r1, [sp, #0]
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip
    cmp	r1, #5
    bne	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    b	.L_skip_4
.L_skip:
    ldr	r3, [sp, #4]
    cmp	r3, #255
    beq	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    movs	r1, #128
    ldr	r0, [sp, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    str	r0, [sp, #20]
    lsr	r4, r4, #24
    movs	r0, #127
    and	r4, r0
    str	r4, [sp, #24]
    ldr	r1, =Duelist
    ldr	r0, =DUELIST_SIZE
    ldr	r5, [sp, #20]
    mul	r0, r5
    add	r0, r0, r1
    ldr	r1, =0x00002AEA
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    asr	r0, r4
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_skip_4
.L_skip_7:
    movs	r2, #0
    str	r2, [sp, #8]
.L_loop_4:
    movs	r1, #1
    ldr	r0, [sp, #8]
    and	r0, r1
    lsl	r5, r0, #7
    movs	r3, #0
    mov	r8, r3
.L_loop_3:
    movs	r0, #0
    mov	r1, r8
    cmp	r1, #4
    ble	.L_skip_8
    movs	r0, #5
.L_skip_8:
    mov	r2, r8
    sub	r1, r2, r0
    orr	r5, r0
    lsl	r0, r5, #24
    lsl	r1, r1, #24
    lsr	r0, r0, #8
    orr	r0, r1
    lsr	r5, r0, #16
    add	r0, r5, #0
    bl	GetCardAtPlace
    add	r6, r0, #0
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r6
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r6
    asr	r0, r0, #7
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r3
    ldrh	r1, [r2, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_GROUND_COLLAPSE
    cmp	r1, r0
    beq	.L_skip_9
    ldr	r0, =CARD_OJAMA_KING
    cmp	r1, r0
    beq	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    add	r0, r2, #0
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    mov	sl, r0
    movs	r4, #0
    cmp	r4, sl
    blt	.L_skip_11
    b	.L_skip_10
.L_skip_11:
    movs	r2, #127
    mov	r9, r2
    movs	r7, #128
    add	r3, #64
    mov	ip, r3
.L_loop_2:
    lsl	r2, r4, #1
    add	r1, r6, #0
    mov	r3, r9
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    add	r2, r2, r0
    add	r0, r6, #0
    and	r0, r7
    asr	r0, r0, #7
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, ip
    ldrb	r0, [r2, #0]
    add	r1, r7, #0
    and	r1, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    mov	r2, r9
    and	r2, r0
    lsl	r2, r2, #8
    ldr	r3, [sp, #20]
    lsl	r0, r3, #7
    movs	r3, #0
    orr	r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    ldr	r3, [sp, #24]
    lsl	r3, r3, #8
    str	r3, [sp, #40]
    orr	r1, r2
    orr	r0, r3
    cmp	r1, r0
    bne	.L_skip_12
    add	r0, r5, #0
    bl	PlaceToCursor
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetPlacePositionLayout2
    add	r1, r0, #0
    lsl	r0, r1, #16
    lsr	r6, r0, #16
    lsr	r4, r1, #16
    movs	r3, #128
    lsl	r3, r3, #1
    lsl	r0, r5, #24
    lsr	r1, r0, #24
    ldr	r0, =FieldView
    ldrb	r0, [r0, #6]
    cmp	r0, #2
    beq	.L_skip_13
    cmp	r0, #2
    bgt	.L_skip_14
    cmp	r0, #1
    beq	.L_skip_15
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    cmp	r0, #3
    beq	.L_skip_17
    b	.L_skip_16
.L_skip_15:
    add	r0, r1, #0
    and	r0, r7
    cmp	r0, #0
    bne	.L_skip_16
.L_loop:
    add	r0, r6, #0
    sub	r0, #8
    lsl	r1, r4, #16
    orr	r0, r1
    movs	r1, #64
    movs	r2, #128
    lsl	r2, r2, #3
    orr	r2, r3
    bl	AddOamEntry
    b	.L_skip_16
.L_skip_13:
    add	r0, r1, #0
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_18
    add	r0, r1, #0
    mov	r5, r9
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_16
.L_skip_18:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_loop
    add	r4, #32
    b	.L_loop
.L_skip_17:
    add	r0, r1, #0
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_16
    add	r0, r6, #0
    sub	r0, #8
    lsl	r1, r4, #16
    orr	r0, r1
    movs	r1, #64
    movs	r2, #128
    lsl	r2, r2, #3
    orr	r2, r3
    bl	AddOamEntry
    b	.L_skip_16
.L_skip_12:
    add	r4, #1
    cmp	r4, sl
    blt	.L_loop_2
.L_skip_10:
    movs	r0, #0
    cmp	r0, #0
    bne	.L_skip_16
    movs	r1, #1
    add	r8, r1
    mov	r2, r8
    cmp	r2, #9
    bgt	.L_skip_19
    b	.L_loop_3
.L_skip_19:
    ldr	r3, [sp, #8]
    add	r3, #1
    str	r3, [sp, #8]
    cmp	r3, #1
    bgt	.L_skip_16
    b	.L_loop_4
.L_skip_16:
    ldr	r0, =DuelFieldState
    add	r1, r0, #0
    add	r1, #40
    add	r0, #41
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #8
    ldrb	r1, [r1, #0]
    orr	r0, r1
    bl	GetPlacePositionLayout2
    add	r1, r0, #0
    lsl	r0, r1, #16
    lsr	r6, r0, #16
    lsr	r4, r1, #16
    movs	r3, #128
    lsl	r3, r3, #1
    movs	r2, #1
    ldr	r0, =FieldView
    ldrb	r0, [r0, #6]
    cmp	r0, #2
    beq	.L_skip_20
    cmp	r0, #2
    bgt	.L_skip_21
    cmp	r0, #1
    beq	.L_skip_22
    b	.L_skip_20
    .ltorg
.L_skip_21:
    cmp	r0, #3
    beq	.L_skip_23
    b	.L_skip_20
.L_skip_22:
    movs	r1, #128
    ldr	r0, [sp, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_20
    b	.L_skip_4
.L_skip_23:
    movs	r1, #128
    ldr	r0, [sp, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_20
    movs	r2, #0
.L_skip_20:
    cmp	r2, #0
    bne	.L_skip_24
    b	.L_skip_4
.L_skip_24:
    add	r0, r6, #0
    sub	r0, #8
    lsl	r1, r4, #16
    orr	r0, r1
    movs	r5, #128
    lsl	r5, r5, #3
    add	r1, r5, #0
    orr	r3, r1
    movs	r1, #64
    add	r2, r3, #0
    bl	AddOamEntry
    b	.L_skip_4
.L_skip_6:
    ldr	r3, =Duelist
    movs	r0, #127
    ldr	r1, [sp, #4]
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    ldr	r2, [sp, #4]
    and	r0, r2
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #62
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    mov	sl, r0
    cmp	r0, #0
    bne	.L_skip_25
    b	.L_skip_4
.L_skip_25:
    movs	r3, #0
    str	r3, [sp, #8]
    ldr	r5, [sp, #12]
    cmp	r5, sl
    blt	.L_skip_26
    b	.L_skip_27
.L_skip_26:
    ldr	r0, =Duelist
    mov	r8, r0
    ldr	r1, [sp, #8]
    lsl	r2, r1, #1
    movs	r5, #127
    ldr	r1, [sp, #4]
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r4, r0, #4
    add	r2, r2, r4
    movs	r6, #128
    ldr	r0, [sp, #4]
    and	r0, r6
    asr	r0, r0, #7
    ldr	r3, =DUELIST_SIZE
    mov	r9, r3
    mov	r3, r9
    mul	r3, r0
    add	r2, r2, r3
    mov	r0, r8
    add	r0, #64
    add	r2, r2, r0
    ldrh	r0, [r2, #0]
    lsl	r1, r0, #16
    cmp	r1, #0
    bne	.L_skip_28
    b	.L_skip_29
.L_skip_28:
    lsr	r1, r1, #24
    str	r1, [sp, #28]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r2, r0, #0
    and	r2, r5
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    and	r0, r6
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    lsr	r0, r0, #23
    mov	r5, r9
    mul	r5, r0
    add	r0, r5, #0
    add	r1, r1, r0
    add	r1, r8
    ldrh	r5, [r1, #50]
    lsl	r0, r5, #20
    lsr	r6, r0, #24
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r5, r0, #24
    ldr	r1, =card_number_to_id
    add	r0, r4, r3
    add	r0, r8
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_GROUND_COLLAPSE
    cmp	r1, r0
    beq	.L_skip_30
    ldr	r0, =CARD_OJAMA_KING
    cmp	r1, r0
    bne	.L_skip_31
.L_skip_30:
    add	r6, r2, #0
    add	r5, r7, #0
.L_skip_31:
    ldr	r0, [sp, #28]
    sub	r0, #1
    cmp	r0, #7
    bhi	.L_case_3
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_2
    .word .L_case
    .word .L_case
    .word .L_case
.L_case:
    movs	r0, #1
    str	r0, [sp, #16]
    b	.L_case_3
.L_case_2:
    movs	r1, #1
    str	r1, [sp, #12]
.L_case_3:
    ldr	r2, [sp, #12]
    cmp	r2, #0
    bne	.L_skip_32
    ldr	r3, [sp, #16]
    cmp	r3, #0
    beq	.L_skip_29
.L_skip_32:
    movs	r7, #127
    and	r7, r5
    cmp	r7, #10
    bhi	.L_skip_29
    lsl	r0, r6, #8
    orr	r0, r5
    bl	PlaceToCursor
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetPlacePositionLayout2
    add	r1, r0, #0
    movs	r3, #192
    ldr	r0, [sp, #28]
    cmp	r0, #3
    bne	.L_skip_33
    add	r3, #64
.L_skip_33:
    lsl	r0, r1, #16
    lsr	r6, r0, #16
    lsr	r4, r1, #16
    ldr	r0, =FieldView
    ldrb	r0, [r0, #6]
    cmp	r0, #2
    beq	.L_skip_34
    cmp	r0, #2
    bgt	.L_skip_35
    cmp	r0, #1
    beq	.L_skip_36
    b	.L_skip_29
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_35:
    cmp	r0, #3
    beq	.L_skip_37
    b	.L_skip_29
.L_skip_36:
    movs	r0, #128
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_29
    add	r0, r6, #0
    sub	r0, #8
    lsl	r1, r4, #16
    orr	r0, r1
    movs	r2, #128
    lsl	r2, r2, #3
    add	r1, r2, #0
    b	.L_skip_38
.L_skip_34:
    movs	r0, #128
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_39
    cmp	r7, #0
    bne	.L_skip_29
.L_skip_39:
    movs	r0, #1
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_40
    add	r4, #32
.L_skip_40:
    add	r0, r6, #0
    sub	r0, #8
    lsl	r1, r4, #16
    orr	r0, r1
    movs	r5, #128
    lsl	r5, r5, #3
    add	r1, r5, #0
.L_skip_38:
    orr	r3, r1
    movs	r1, #64
    add	r2, r3, #0
    bl	AddOamEntry
    b	.L_skip_29
.L_skip_37:
    movs	r0, #128
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_29
    add	r0, r6, #0
    sub	r0, #8
    lsl	r1, r4, #16
    orr	r0, r1
    movs	r2, #128
    lsl	r2, r2, #3
    add	r1, r2, #0
    orr	r3, r1
    movs	r1, #64
    add	r2, r3, #0
    bl	AddOamEntry
.L_skip_29:
    ldr	r3, [sp, #8]
    add	r3, #1
    str	r3, [sp, #8]
    cmp	r3, sl
    bge	.L_skip_27
    b	.L_skip_26
.L_skip_27:
    ldr	r0, =DuelFieldState
    add	r1, r0, #0
    add	r1, #40
    add	r0, #41
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #8
    ldrb	r1, [r1, #0]
    orr	r0, r1
    bl	GetPlacePositionLayout2
    add	r1, r0, #0
    movs	r3, #192
    lsl	r0, r1, #16
    lsr	r6, r0, #16
    lsr	r4, r1, #16
    movs	r2, #1
    ldr	r0, =FieldView
    ldrb	r0, [r0, #6]
    cmp	r0, #2
    beq	.L_skip_41
    cmp	r0, #2
    bgt	.L_skip_42
    cmp	r0, #1
    beq	.L_skip_43
    b	.L_skip_41
    .ltorg
.L_skip_42:
    cmp	r0, #3
    beq	.L_skip_44
    b	.L_skip_41
.L_skip_43:
    movs	r1, #128
    ldr	r0, [sp, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_41
    b	.L_skip_4
.L_skip_44:
    movs	r1, #128
    ldr	r0, [sp, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_41
    movs	r2, #0
.L_skip_41:
    cmp	r2, #0
    bne	.L_skip_45
    b	.L_skip_4
.L_skip_45:
    ldr	r5, [sp, #16]
    cmp	r5, #0
    beq	.L_skip_46
    ldr	r0, [sp, #12]
    cmp	r0, #0
    beq	.L_skip_47
    add	r6, #8
.L_skip_47:
    add	r0, r6, #0
    sub	r0, #8
    lsl	r1, r4, #16
    orr	r0, r1
    movs	r2, #128
    lsl	r2, r2, #3
    add	r1, r2, #0
    add	r2, r3, #0
    orr	r2, r1
    movs	r1, #64
    str	r3, [sp, #36]
    bl	AddOamEntry
    ldr	r3, [sp, #36]
.L_skip_46:
    ldr	r5, [sp, #12]
    cmp	r5, #0
    bne	.L_skip_48
    b	.L_skip_4
.L_skip_48:
    ldr	r0, [sp, #16]
    cmp	r0, #0
    beq	.L_skip_49
    sub	r6, #16
.L_skip_49:
    add	r0, r3, #0
    add	r0, #64
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    add	r0, r6, #0
    sub	r0, #8
    lsl	r1, r4, #16
    orr	r0, r1
    movs	r2, #128
    lsl	r2, r2, #3
    add	r1, r2, #0
    orr	r3, r1
    lsl	r2, r3, #16
    lsr	r2, r2, #16
    movs	r1, #64
    bl	AddOamEntry
    b	.L_skip_4
.L_skip_3:
    ldr	r6, =Duelist
    movs	r2, #127
    ldr	r0, [sp, #4]
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r4, #128
    ldr	r0, [sp, #4]
    and	r0, r4
    asr	r0, r0, #7
    ldr	r5, =DUELIST_SIZE
    mul	r0, r5
    add	r1, r1, r0
    add	r3, r1, r6
    add	r0, r3, #0
    add	r0, #61
    ldrb	r0, [r0, #0]
    mov	sl, r0
    cmp	r0, #0
    bne	.L_skip_50
    b	.L_skip_4
.L_skip_50:
    add	r0, r3, #0
    add	r0, #60
    ldrb	r1, [r0, #0]
    add	r0, r1, #0
    and	r0, r2
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    and	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    add	r0, r1, #0
    mul	r0, r5
    add	r2, r2, r0
    add	r2, r2, r6
    ldrh	r5, [r2, #50]
    lsl	r0, r5, #20
    lsr	r7, r0, #24
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r5, r0, #24
    movs	r0, #1
    str	r0, [sp, #32]
    ldr	r1, =card_number_to_id
    ldrh	r2, [r3, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldr	r1, =CARD_GROUND_COLLAPSE
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_51
    add	r0, r3, #0
    add	r0, #62
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    str	r0, [sp, #32]
    ldr	r0, [sp, #4]
    movs	r1, #31
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_51
    movs	r3, #0
    str	r3, [sp, #32]
.L_skip_51:
    mov	r0, sl
    sub	r0, #1
    cmp	r0, #7
    bhi	.L_case_6
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable_2:
    .word .L_case_4
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_5
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
.L_case_4:
    movs	r0, #1
    str	r0, [sp, #16]
    b	.L_case_6
.L_case_5:
    movs	r1, #1
    str	r1, [sp, #12]
.L_case_6:
    ldr	r2, [sp, #12]
    cmp	r2, #0
    bne	.L_skip_52
    ldr	r3, [sp, #16]
    cmp	r3, #0
    bne	.L_skip_52
    b	.L_skip_4
.L_skip_52:
    movs	r0, #0
    str	r0, [sp, #8]
    ldr	r1, [sp, #32]
    cmp	r0, r1
    blt	.L_skip_53
    b	.L_skip_54
.L_skip_53:
    ldr	r2, =Duelist
    mov	sl, r2
    movs	r3, #127
    mov	r9, r3
    movs	r0, #128
    mov	r8, r0
.L_loop_5:
    ldr	r1, [sp, #4]
    mov	r2, r9
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r3, r0, #4
    ldr	r0, [sp, #4]
    mov	r1, r8
    and	r0, r1
    asr	r0, r0, #7
    ldr	r1, =DUELIST_SIZE
    add	r2, r0, #0
    mul	r2, r1
    add	r0, r3, r2
    add	r0, sl
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldr	r1, =CARD_GROUND_COLLAPSE
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_55
    ldr	r5, [sp, #8]
    lsl	r0, r5, #1
    add	r0, r0, r3
    add	r0, r0, r2
    ldr	r1, =Duelist + Duelist_cards + 0x1C
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    mov	r7, r9
    and	r7, r1
    mov	r0, r8
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r5, r0, #24
.L_skip_55:
    add	r0, r5, #0
    mov	r2, r9
    and	r0, r2
    cmp	r0, #10
    bhi	.L_skip_56
    lsl	r0, r7, #8
    orr	r0, r5
    bl	PlaceToCursor
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetPlacePositionLayout2
    add	r1, r0, #0
    lsl	r0, r1, #16
    lsr	r6, r0, #16
    lsr	r4, r1, #16
    movs	r3, #192
    ldr	r0, [sp, #12]
    cmp	r0, #0
    beq	.L_skip_57
    add	r3, #64
.L_skip_57:
    ldr	r0, =FieldView
    ldrb	r0, [r0, #6]
    cmp	r0, #2
    beq	.L_skip_56
    cmp	r0, #2
    bgt	.L_skip_58
    cmp	r0, #1
    beq	.L_skip_59
    b	.L_skip_56
    .ltorg
.L_skip_58:
    cmp	r0, #3
    beq	.L_skip_60
    b	.L_skip_56
.L_skip_59:
    add	r0, r5, #0
    mov	r1, r8
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_56
    add	r0, r6, #0
    sub	r0, #8
    lsl	r1, r4, #16
    orr	r0, r1
    movs	r2, #128
    lsl	r2, r2, #3
    add	r1, r2, #0
    orr	r3, r1
    movs	r1, #64
    add	r2, r3, #0
    bl	AddOamEntry
    b	.L_skip_56
.L_skip_60:
    add	r0, r5, #0
    mov	r1, r8
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_56
    add	r0, r6, #0
    sub	r0, #8
    lsl	r1, r4, #16
    orr	r0, r1
    movs	r2, #128
    lsl	r2, r2, #3
    add	r1, r2, #0
    orr	r3, r1
    movs	r1, #64
    add	r2, r3, #0
    bl	AddOamEntry
.L_skip_56:
    ldr	r3, [sp, #8]
    add	r3, #1
    str	r3, [sp, #8]
    ldr	r0, [sp, #32]
    cmp	r3, r0
    blt	.L_loop_5
.L_skip_54:
    ldr	r0, =DuelFieldState
    add	r1, r0, #0
    add	r1, #40
    add	r0, #41
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #8
    ldrb	r1, [r1, #0]
    orr	r0, r1
    bl	GetPlacePositionLayout2
    add	r1, r0, #0
    movs	r3, #192
    lsl	r0, r1, #16
    lsr	r6, r0, #16
    lsr	r4, r1, #16
    movs	r2, #1
    ldr	r0, =FieldView
    ldrb	r0, [r0, #6]
    cmp	r0, #2
    beq	.L_skip_61
    cmp	r0, #2
    bgt	.L_skip_62
    cmp	r0, #1
    beq	.L_skip_63
    b	.L_skip_61
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_62:
    cmp	r0, #3
    beq	.L_skip_64
    b	.L_skip_61
.L_skip_63:
    movs	r1, #128
    ldr	r0, [sp, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_61
    b	.L_skip_4
.L_skip_64:
    movs	r1, #128
    ldr	r0, [sp, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_61
    movs	r2, #0
.L_skip_61:
    cmp	r2, #0
    beq	.L_skip_4
    ldr	r1, [sp, #12]
    cmp	r1, #0
    beq	.L_skip_65
    add	r0, r3, #0
    add	r0, #64
    lsl	r0, r0, #16
    lsr	r3, r0, #16
.L_skip_65:
    add	r0, r6, #0
    sub	r0, #8
    lsl	r1, r4, #16
    orr	r0, r1
    movs	r2, #128
    lsl	r2, r2, #3
    add	r1, r2, #0
    orr	r3, r1
    lsl	r2, r3, #16
    lsr	r2, r2, #16
    movs	r1, #64
    bl	AddOamEntry
.L_skip_4:
    add	sp, #44
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
