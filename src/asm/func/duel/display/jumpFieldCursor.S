.file "jumpFieldCursor.S"
.thumb
JumpFieldCursor:
    push	{r4, r5, r6, lr}
    ldr	r0, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r1, r0, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #27
    lsr	r1, r1, #29
    add	r4, r0, #0
    cmp	r1, #6
    bls	.L_skip
    b	.L_case_2
.L_skip:
    lsl	r0, r1, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_3
    .word .L_case_2
    .word .L_case_2
.L_case:
    movs	r0, #12
    bl	MoveFieldCursorTo
    b	.L_case_2
.L_case_3:
    ldr	r2, =DuelFieldState
    add	r2, #148
    ldrb	r3, [r2, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    movs	r0, #1
    and	r1, r0
    movs	r0, #2
    neg	r0, r0
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_2
    cmp	r0, #1
    beq	.L_skip_3
    b	.L_case_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r4, [r4, #28]
    and	r0, r4
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r0, #0
    beq	.L_case_2
    movs	r0, #15
    bl	MoveFieldCursorTo
    b	.L_case_2
.L_skip_3:
    movs	r5, #0
.L_loop:
    lsl	r0, r5, #24
    lsr	r4, r0, #16
    add	r0, r4, #0
    bl	GetCardAtPlace
    cmp	r0, #255
    bne	.L_skip_4
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    movs	r5, #0
.L_loop_2:
    lsl	r1, r5, #24
    movs	r0, #160
    lsl	r0, r0, #11
    orr	r0, r1
    lsr	r4, r0, #16
    add	r0, r4, #0
    bl	GetCardAtPlace
    cmp	r0, #255
    bne	.L_skip_4
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_2
    b	.L_case_2
.L_case_4:
    bl	GetCursorPlace
    lsl	r4, r0, #16
    lsr	r0, r4, #16
    bl	GetCardAtPlace
    movs	r1, #10
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_5
    lsr	r4, r4, #24
    movs	r0, #127
    and	r4, r0
    movs	r5, #0
.L_loop_3:
    add	r4, #1
    cmp	r4, #4
    ble	.L_skip_6
    sub	r4, #5
.L_skip_6:
    lsl	r0, r4, #24
    lsr	r6, r0, #16
    add	r0, r6, #0
    bl	GetCardAtPlace
    movs	r1, #10
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_7
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_3
    b	.L_case_2
.L_skip_4:
    add	r0, r4, #0
    bl	MoveFieldCursorTo
    b	.L_case_2
.L_skip_7:
    add	r0, r6, #0
    bl	MoveFieldCursorTo
    b	.L_case_2
.L_skip_5:
    movs	r5, #0
    b	.L_skip_8
.L_loop_4:
    add	r5, #1
.L_skip_8:
    cmp	r5, #4
    bgt	.L_case_2
    lsl	r0, r5, #24
    lsr	r4, r0, #16
    add	r0, r4, #0
    bl	GetCardAtPlace
    movs	r1, #10
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loop_4
    add	r0, r4, #0
    bl	MoveFieldCursorTo
.L_case_2:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
