.file "_F_0803B7D0.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    ldr	r0, [r6, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #10
    cmp	r0, r1
    bne	.L_skip
    ldrb	r4, [r6, #4]
    ldrh	r0, [r6, #4]
    lsr	r5, r0, #8
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_0800E874
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_0800E8D0
    cmp	r0, #0
    bne	.L_skip
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    cmp	r0, r4
    beq	.L_skip
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_0801A36C
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
