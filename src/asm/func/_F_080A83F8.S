.file "_F_080A83F8.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    add	r5, r1, #0
    b	.L_skip
.L_loop:
    add	r0, r6, #0
    bl	F_080A83B8
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    add	r0, r5, #0
    bl	F_080A83B8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r4, r0
    beq	.L_skip_2
    sub	r0, r4, r0
    b	.L_return
.L_skip_2:
    movs	r0, #0
    ldrsb	r0, [r6, r0]
    cmp	r0, #0
    blt	.L_skip_3
    add	r6, #1
    add	r5, #1
    b	.L_skip
.L_skip_3:
    add	r6, #2
    add	r5, #2
.L_skip:
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    bne	.L_loop
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
