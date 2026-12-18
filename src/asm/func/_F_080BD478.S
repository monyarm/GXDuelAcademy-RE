.file "_F_080BD478.S"
.thumb
F_080BD478:
    push	{lr}
    ldr	r0, =SysState
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    cmp	r2, #0
    beq	.L_return
    ldrh	r3, [r2, #16]
    lsr	r0, r3, #8
    lsl	r0, r0, #8
    ldrb	r1, [r2, #16]
    orr	r0, r1
    ldrh	r3, [r2, #18]
    lsr	r1, r3, #8
    lsl	r1, r1, #8
    ldrb	r2, [r2, #18]
    orr	r1, r2
    lsl	r1, r1, #16
    orr	r0, r1
    movs	r1, #0
    movs	r2, #0
    bl	F_080BB8C0
.L_return:
    pop	{r0}
    bx	r0
    .ltorg
