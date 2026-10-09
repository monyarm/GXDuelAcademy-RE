.file "_F_08083A38.S"
.thumb
    push	{lr}
    movs	r0, #1
    bl	F_080E26A4
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r2, #132
    lsl	r2, r2, #6
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r0, #15
    bl	F_080E6DAC
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
