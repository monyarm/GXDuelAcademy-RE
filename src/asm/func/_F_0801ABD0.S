.file "_F_0801ABD0.S"
.thumb
    push	{lr}
    cmp	r1, #0
    beq	.L_return
    movs	r2, #43
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =0x0000802B
.L_skip:
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r2, #0
    bl	F_08022084
.L_return:
    pop	{r0}
    bx	r0
    .ltorg
