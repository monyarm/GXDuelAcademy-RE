.file "_F_0806CB30.S"
.thumb
F_0806CB30:
    push	{lr}
    movs	r3, #1
    bl	F_0806CA2C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_return
    ldr	r0, =MonsterRecord
    add	r0, #94
    movs	r1, #61
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #32
    orr	r1, r2
    strb	r1, [r0, #0]
.L_return:
    pop	{r0}
    bx	r0
    .ltorg
