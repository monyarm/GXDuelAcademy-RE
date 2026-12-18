.file "_F_080AC43C.S"
.thumb
F_080AC43C:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    add	r4, r1, #0
    add	r0, r2, #0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r3, r3, #16
    lsr	r7, r3, #16
    movs	r5, #0
    movs	r1, #10
    bl	FastModulo
    add	r0, #48
    strb	r0, [r6, #0]
    movs	r3, #2
    movs	r0, #46
    strb	r0, [r6, #1]
    cmp	r4, #0
    beq	.L_skip
    b	.L_skip_2
.L_loop:
    add	r1, r3, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    add	r1, r6, r1
    strb	r2, [r1, #0]
    add	r4, #1
    add	r5, #1
.L_skip_2:
    ldrb	r2, [r4, #0]
    cmp	r2, #0
    bne	.L_loop
.L_skip:
    cmp	r7, #0
    bne	.L_skip_3
    add	r1, r3, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    add	r1, r6, r1
    strb	r7, [r1, #0]
    b	.L_skip_4
.L_skip_3:
    cmp	r5, r7
    bge	.L_skip_5
    movs	r2, #32
    sub	r5, r7, r5
.L_loop_2:
    add	r1, r3, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    add	r1, r6, r1
    strb	r2, [r1, #0]
    sub	r5, #1
    cmp	r5, #0
    bne	.L_loop_2
.L_skip_5:
    add	r0, r3, #0
    add	r1, r0, #1
    lsl	r1, r1, #16
    lsr	r3, r1, #16
    add	r0, r6, r0
    movs	r1, #0
    strb	r1, [r0, #0]
.L_skip_4:
    add	r0, r3, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
