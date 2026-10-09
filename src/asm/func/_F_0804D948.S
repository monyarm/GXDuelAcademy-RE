.file "_F_0804D948.S"
.thumb
    push	{r4, r5, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldrb	r0, [r4, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r5, #250
    lsl	r5, r5, #2
    add	r1, r5, #0
    bl	F_0801ABF0
    ldrh	r1, [r4, #6]
    cmp	r1, #255
    beq	.L_skip
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    bl	F_0801ABF0
.L_skip:
    movs	r0, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
