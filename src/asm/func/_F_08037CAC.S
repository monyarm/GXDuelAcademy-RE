.file "_F_08037CAC.S"
.thumb
    push	{r4, r5, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    bl	F_08030304
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_080318E4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
