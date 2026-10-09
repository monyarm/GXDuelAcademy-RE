.file "_F_0800BC08.S"
.thumb
    push	{lr}
    bl	F_080C4454
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    bl	F_080C4494
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
