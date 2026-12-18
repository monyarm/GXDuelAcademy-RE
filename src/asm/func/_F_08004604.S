.file "_F_08004604.S"
.thumb
F_08004604:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    ldr	r0, =SysState
    movs	r1, #232
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    cmp	r2, #0
    beq	.L_return
    movs	r1, #3
    and	r1, r3
    lsl	r1, r1, #6
    movs	r0, #63
    ldrb	r3, [r2, #3]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #3]
    strh	r4, [r2, #6]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
