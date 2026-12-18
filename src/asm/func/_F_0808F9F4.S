.file "_F_0808F9F4.S"
.thumb
F_0808F9F4:
    push	{lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r1, r0, #0
    cmp	r0, #1
    blt	.L_return
    cmp	r0, #4
    bgt	.L_skip
    movs	r0, #13
    bl	F_080E6D88
    b	.L_return
.L_skip:
    cmp	r1, #8
    bgt	.L_return
    cmp	r1, #7
    blt	.L_return
    movs	r0, #12
    bl	F_080E6D88
.L_return:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
