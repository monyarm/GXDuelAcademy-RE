.file "_F_08009E7C.S"
.thumb
    push	{lr}
    bl	F_0809A1E0
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
