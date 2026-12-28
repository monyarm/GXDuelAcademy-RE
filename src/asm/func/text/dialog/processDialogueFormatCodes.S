.file "processDialogueFormatCodes.S"
.thumb
ProcessDialogueFormatCodes:
    push	{r4, r5, lr}
    ldr	r0, =SysState
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    movs	r5, #0
    cmp	r4, #0
    bne	.L_skip
    b	.L_skip_2
    .ltorg
.L_loop:
    ldr	r0, [r4, #64]
    add	r1, r0, #1
    ldrb	r0, [r0, #1]
    cmp	r0, #67
    bne	.L_skip_3
    ldrb	r1, [r1, #1]
    sub	r1, #48
    movs	r0, #162
    lsl	r0, r0, #1
    add	r2, r4, r0
    strh	r1, [r2, #0]
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bls	.L_skip_4
    cmp	r1, #3
    bgt	.L_skip_5
.L_skip_4:
    cmp	r0, #1
    bcs	.L_skip_6
    movs	r1, #1
    b	.L_skip_6
.L_skip_5:
    movs	r1, #4
.L_skip_6:
    movs	r2, #162
    lsl	r2, r2, #1
    add	r0, r4, r2
    strh	r1, [r0, #0]
    ldr	r0, [r4, #64]
    add	r0, r0, r3
    str	r0, [r4, #64]
    cmp	r5, #0
    bne	.L_skip_3
.L_skip:
    ldr	r0, [r4, #64]
    bl	GetFormatCodeArgLength
    add	r3, r0, #0
    cmp	r3, #0
    bne	.L_loop
.L_skip_3:
    ldr	r0, [r4, #64]
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_7
    add	r0, r4, #0
    add	r0, #28
    add	r1, r4, #0
    add	r1, #60
    bl	PopFormatStack
    cmp	r0, #0
    beq	.L_skip_7
    str	r0, [r4, #64]
    movs	r3, #204
    lsl	r3, r3, #1
    add	r2, r4, r3
    movs	r0, #32
    ldrb	r1, [r2, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    sub	r3, #84
    add	r1, r4, r3
    movs	r0, #1
    strh	r0, [r1, #0]
    sub	r0, #34
    ldrb	r1, [r2, #0]
    and	r0, r1
    strb	r0, [r2, #0]
.L_skip_7:
    ldr	r0, [r4, #64]
    ldrb	r2, [r0, #0]
    cmp	r2, #35
    bne	.L_skip_8
    movs	r3, #1
    ldrb	r1, [r0, #1]
    cmp	r1, #107
    beq	.L_skip_9
    cmp	r1, #107
    bgt	.L_skip_10
    cmp	r1, #62
    beq	.L_skip_11
    cmp	r1, #101
    beq	.L_skip_12
    b	.L_skip_13
.L_skip_10:
    cmp	r1, #110
    beq	.L_skip_14
    cmp	r1, #114
    beq	.L_skip_15
    b	.L_skip_13
.L_skip_14:
    movs	r0, #3
    strh	r0, [r4, #20]
    b	.L_skip_13
.L_skip_9:
    movs	r0, #4
    strh	r0, [r4, #20]
    movs	r0, #204
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_13
.L_skip_15:
    movs	r0, #4
    strh	r0, [r4, #20]
    movs	r0, #204
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_13
.L_skip_12:
    movs	r1, #204
    lsl	r1, r1, #1
    add	r0, r4, r1
    movs	r1, #16
    ldrb	r2, [r0, #0]
    orr	r1, r2
    movs	r2, #2
    orr	r1, r2
    strb	r1, [r0, #0]
    b	.L_skip_13
.L_skip_11:
    add	r0, #2
    movs	r1, #1
    bl	ParseDecimalDigits
    add	r0, #1
    movs	r3, #200
    lsl	r3, r3, #1
    add	r1, r4, r3
    movs	r2, #0
    strh	r0, [r1, #0]
    add	r1, r0, #0
    sub	r1, #1
    lsl	r1, r1, #1
    sub	r3, #20
    add	r0, r4, r3
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    sub	r1, #1
    cmp	r1, #0
    ble	.L_skip_16
    ldr	r0, [r4, #64]
    add	r0, #4
    bl	ParseDecimalDigits
    movs	r2, #201
    lsl	r2, r2, #1
    add	r1, r4, r2
    strh	r0, [r1, #0]
    b	.L_skip_17
.L_skip_16:
    movs	r3, #201
    lsl	r3, r3, #1
    add	r0, r4, r3
    strh	r2, [r0, #0]
.L_skip_17:
    movs	r0, #6
    strh	r0, [r4, #20]
    movs	r0, #204
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r3, #1
.L_skip_13:
    cmp	r3, #1
    beq	.L_skip_18
    movs	r0, #0
    b	.L_return
.L_skip_8:
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #204
    lsl	r0, r0, #1
    add	r3, r4, r0
    movs	r0, #4
    ldrb	r2, [r3, #0]
    orr	r2, r0
    strb	r2, [r3, #0]
    movs	r0, #16
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_19
    movs	r0, #17
    neg	r0, r0
    and	r2, r0
    strb	r2, [r3, #0]
    movs	r0, #7
    b	.L_skip_20
.L_skip_19:
    ldr	r0, [r4, #0]
    movs	r1, #6
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_21
    movs	r0, #2
    orr	r2, r0
    b	.L_skip_22
.L_skip_21:
    movs	r0, #3
    neg	r0, r0
    and	r2, r0
.L_skip_22:
    strb	r2, [r3, #0]
    movs	r0, #4
.L_skip_20:
    strh	r0, [r4, #20]
    b	.L_skip_2
.L_skip_18:
    ldr	r0, [r4, #64]
    bl	HandleHashFormatCodes
    ldr	r1, [r4, #64]
    add	r1, r1, r0
    str	r1, [r4, #64]
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
