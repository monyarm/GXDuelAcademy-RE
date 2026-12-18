.file "_F_080BD700.S"
.thumb
F_080BD700:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r3, #0
    cmp	r3, r2
    bge	.L_skip
.L_loop:
    ldrh	r4, [r1, #0]
    cmp	r4, r0
    bne	.L_skip_2
    movs	r0, #1
    b	.L_return
.L_skip_2:
    add	r1, #2
    add	r3, #1
    cmp	r3, r2
    blt	.L_loop
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
