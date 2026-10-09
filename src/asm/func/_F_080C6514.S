.file "_F_080C6514.S"
.thumb
    push	{lr}
    bl	F_080E6EA8
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    bl	F_080E6F38
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
