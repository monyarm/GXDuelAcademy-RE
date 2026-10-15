.file "_F_080EA480.S"
.thumb
    push	{r4, lr}
    ldr	r2, =D_097FD74C
    ldr	r4, =TimedDuelScreen
    ldrb	r0, [r4, #28]
    lsl	r1, r0, #26
    lsr	r0, r1, #29
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    lsr	r0, r1, #29
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r2, [r4, #28]
    lsl	r1, r2, #26
    lsr	r1, r1, #29
    add	r1, #1
    movs	r0, #7
    and	r1, r0
    lsl	r1, r1, #3
    movs	r0, #57
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #28]
.L_skip_2:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
