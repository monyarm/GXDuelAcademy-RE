.file "_F_08001B04.S"
.thumb
F_08001B04:
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    lsl	r2, r2, #16
    lsr	r7, r2, #16
    lsl	r3, r3, #16
    lsr	r6, r3, #16
    add	r0, r5, #0
    add	r1, r4, #0
    add	r2, r6, #0
    bl	F_080E1CBC
    cmp	r7, #0
    beq	.L_return
    movs	r2, #0
    cmp	r2, r6
    bcs	.L_return
.L_loop:
    ldrb	r0, [r5, #0]
    add	r1, r0, #0
    cmp	r1, #0
    beq	.L_skip
    add	r0, r0, r7
    strb	r0, [r5, #0]
    b	.L_skip_2
.L_skip:
    strb	r1, [r5, #0]
.L_skip_2:
    add	r5, #1
    add	r2, #1
    cmp	r2, r6
    bcc	.L_loop
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
