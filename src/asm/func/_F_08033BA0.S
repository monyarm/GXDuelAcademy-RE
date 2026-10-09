.file "_F_08033BA0.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    movs	r4, #0
    movs	r6, #1
.L_loop:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r6, r0
    add	r1, r4, #0
    bl	F_0800E874
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r6, r0
    add	r1, r4, #0
    bl	F_0800E888
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    b	.L_return
.L_skip:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
