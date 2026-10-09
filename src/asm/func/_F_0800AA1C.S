.file "_F_0800AA1C.S"
.thumb
    push	{lr}
    bl	F_08099C20
    cmp	r0, #0
    beq	.L_return
    ldr	r1, =0x02019F00
    movs	r0, #17
    neg	r0, r0
    ldrb	r2, [r1, #1]
    and	r0, r2
    strb	r0, [r1, #1]
.L_return:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
