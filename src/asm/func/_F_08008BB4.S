.file "_F_08008BB4.S"
.thumb
F_08008BB4:
    push	{r4, lr}
    ldr	r4, =DuelState
    ldrb	r1, [r4, #24]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    cmp	r0, #2
    beq	.L_skip
    cmp	r0, #2
    bgt	.L_skip_2
    cmp	r0, #1
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #3
    beq	.L_skip_5
    cmp	r0, #4
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    ldr	r0, [r4, #24]
    lsl	r0, r0, #7
    lsr	r0, r0, #16
    bl	AskForChoice
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_4
.L_loop:
    ldrb	r2, [r4, #24]
    lsl	r1, r2, #27
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #31
    neg	r0, r0
    and	r0, r2
.L_loop_2:
    orr	r0, r1
    strb	r0, [r4, #24]
    b	.L_skip_4
.L_skip:
    ldr	r0, [r4, #24]
    lsl	r0, r0, #7
    lsr	r0, r0, #16
    bl	ChooseZoneKeys
    add	r1, r0, #0
    movs	r0, #1
    neg	r0, r0
    cmp	r1, r0
    beq	.L_loop
    cmp	r1, #1
    bne	.L_skip_4
    movs	r0, #31
    neg	r0, r0
    ldrb	r1, [r4, #24]
    and	r0, r1
    movs	r1, #8
    b	.L_loop_2
.L_skip_5:
    ldr	r0, [r4, #24]
    lsl	r0, r0, #7
    lsr	r0, r0, #16
    bl	F_08008ABC
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #31
    neg	r0, r0
    ldrb	r1, [r4, #24]
    and	r0, r1
    strb	r0, [r4, #24]
    b	.L_skip_4
.L_skip_6:
    ldr	r0, [r4, #24]
    lsl	r0, r0, #7
    lsr	r0, r0, #16
    bl	F_08008ABC
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #31
    neg	r0, r0
    ldrb	r1, [r4, #24]
    and	r0, r1
    strb	r0, [r4, #24]
    movs	r0, #2
    b	.L_return
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
