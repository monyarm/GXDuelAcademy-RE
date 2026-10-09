.file "_F_080F18C4.S"
.thumb
    push	{r4, r5, lr}
    add	r4, r0, #0
    cmp	r4, #0
    bge	.L_skip
    movs	r0, #1
    neg	r0, r0
    neg	r1, r4
    bl	F_080F1820
    b	.L_return
.L_skip:
    ldr	r5, =0x03000B48
    b	.L_skip_2
    .ltorg
.L_loop:
    add	r0, r5, #0
    bl	F_080EFA64
.L_skip_2:
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
