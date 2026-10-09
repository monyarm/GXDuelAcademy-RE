.file "_F_080F1B5C.S"
.thumb
    push	{lr}
    cmp	r0, #0
    bge	.L_skip
    movs	r0, #0
    bl	F_080F1B00
    movs	r0, #1
    bl	F_080F1B00
    movs	r0, #2
    bl	F_080F1B00
    b	.L_return
.L_skip:
    bl	F_080F1B00
.L_return:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
