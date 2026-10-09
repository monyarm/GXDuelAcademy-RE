.file "_F_08006160.S"
.thumb
    push	{lr}
    bl	F_08009EB0
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    bl	F_0807A3BC
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
