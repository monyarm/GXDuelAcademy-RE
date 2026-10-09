.file "_F_08041AF4.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #15
    ldrb	r1, [r7, #8]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip
    movs	r2, #0
.L_loop_2:
    cmp	r2, #0
    beq	.L_skip_2
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r5, r0, #31
    b	.L_skip_3
.L_skip_2:
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r5, r1, r0
.L_skip_3:
    movs	r4, #0
    add	r6, r2, #1
.L_loop:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_0800E874
    cmp	r0, #0
    beq	.L_skip_4
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_0800E888
    cmp	r0, #0
    beq	.L_skip_4
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_08015A40
.L_skip_4:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    add	r2, r6, #0
    cmp	r2, #1
    ble	.L_loop_2
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
