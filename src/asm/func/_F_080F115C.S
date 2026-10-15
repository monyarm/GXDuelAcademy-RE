.file "_F_080F115C.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    add	r5, r1, #0
    add	r7, r2, #0
    ldr	r4, =UnkRam_03000D6C
    movs	r1, #162
    lsl	r1, r1, #1
    add	r0, r4, r1
    movs	r1, #0
    ldrsh	r0, [r0, r1]
    cmp	r0, r6
    bne	.L_skip
    bl	F_080F091C
.L_skip:
    movs	r2, #8
.L_loop:
    ldrb	r1, [r4, #31]
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    movs	r1, #14
    ldrsh	r0, [r4, r1]
    cmp	r0, r6
    bne	.L_skip_2
    ldrh	r0, [r4, #8]
    add	r0, r0, r5
    strh	r0, [r4, #20]
    add	r0, r5, #0
    add	r1, r7, #0
    bl	BiosDiv
    strh	r0, [r4, #22]
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_2:
    add	r4, #40
    sub	r2, #1
    cmp	r2, #0
    bne	.L_loop
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
