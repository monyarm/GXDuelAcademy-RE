.file "_F_080195A8.S"
.thumb
    push	{r4, r5, lr}
    add	r4, r0, #0
    add	r3, r1, #0
    lsl	r2, r2, #16
    lsr	r5, r2, #16
    movs	r1, #15
    add	r2, r3, #0
    bl	F_0800E6A0
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    cmp	r1, #255
    bne	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    add	r0, r4, #0
    add	r2, r5, #0
    bl	F_08019598
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
