.file "_F_080C564C.S"
.thumb
    push	{r4, lr}
    ldr	r4, =0x0200A1D0
    ldrb	r1, [r4, #16]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_return
    .ltorg
.L_skip_2:
    cmp	r0, #3
    beq	.L_skip_4
    cmp	r0, #5
    beq	.L_skip_5
    b	.L_return
.L_skip_3:
    bl	F_080C4E78
    cmp	r0, #0
    beq	.L_return
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #16]
    and	r0, r1
    movs	r1, #1
    b	.L_skip_6
.L_skip:
    bl	F_080BF110
    cmp	r0, #0
    beq	.L_return
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #16]
    and	r0, r1
    movs	r1, #3
    b	.L_skip_6
.L_skip_4:
    bl	F_080BF3F8
    cmp	r0, #0
    beq	.L_return
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #16]
    and	r0, r1
    movs	r1, #5
.L_skip_6:
    orr	r0, r1
    strb	r0, [r4, #16]
    b	.L_return
.L_skip_5:
    bl	F_080BF830
    cmp	r0, #0
    beq	.L_return
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #16]
    and	r0, r1
    strb	r0, [r4, #16]
    movs	r2, #0
    str	r2, [r4, #20]
    movs	r0, #97
    neg	r0, r0
    ldrb	r1, [r4, #1]
    and	r0, r1
    strb	r0, [r4, #1]
    ldr	r0, [r4, #0]
    ldr	r1, =0xFFE07FFF
    and	r0, r1
    movs	r1, #240
    lsl	r1, r1, #11
    orr	r0, r1
    str	r0, [r4, #0]
    strh	r2, [r4, #4]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
