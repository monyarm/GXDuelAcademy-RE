.file "_F_08098784.S"
.thumb
F_08098784:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    lsl	r1, r1, #16
    lsr	r6, r0, #21
    cmp	r1, #0
    beq	.L_skip
    add	r4, r6, #0
    cmp	r6, #7
    bgt	.L_return
    lsl	r0, r6, #5
    movs	r1, #128
    lsl	r1, r1, #2
    add	r0, r0, r1
    sub	r5, r0, r2
.L_loop:
    movs	r0, #145
    lsl	r0, r0, #16
    orr	r0, r5
    lsl	r2, r4, #18
    movs	r1, #240
    lsl	r1, r1, #18
    add	r2, r2, r1
    lsr	r2, r2, #16
    movs	r1, #129
    lsl	r1, r1, #7
    bl	AddOamEntry
    add	r5, #32
    add	r4, #1
    cmp	r4, #7
    ble	.L_loop
    b	.L_return
.L_skip:
    movs	r0, #31
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r6, #1
    lsl	r0, r0, #16
    lsr	r6, r0, #16
.L_skip_2:
    movs	r4, #0
    cmp	r4, r6
    bge	.L_return
    neg	r0, r2
    add	r5, r0, #0
    add	r5, #240
.L_loop_2:
    movs	r0, #145
    lsl	r0, r0, #16
    orr	r0, r5
    lsl	r2, r4, #18
    movs	r1, #240
    lsl	r1, r1, #18
    add	r2, r2, r1
    lsr	r2, r2, #16
    movs	r1, #129
    lsl	r1, r1, #7
    bl	AddOamEntry
    add	r5, #32
    add	r4, #1
    cmp	r4, r6
    blt	.L_loop_2
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
