.file "_F_0800B374.S"
.thumb
    push	{r4, lr}
    ldr	r4, =0x02019F00
    ldrh	r0, [r4, #8]
    bl	F_08090644
    cmp	r0, #0
    beq	.L_return
    movs	r0, #17
    neg	r0, r0
    ldrb	r1, [r4, #1]
    and	r0, r1
    strb	r0, [r4, #1]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
