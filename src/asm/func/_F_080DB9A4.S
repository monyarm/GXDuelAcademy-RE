.file "_F_080DB9A4.S"
.thumb
    push	{lr}
    movs	r0, #1
    bl	F_080E2634
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
