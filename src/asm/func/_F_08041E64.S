.file "_F_08041E64.S"
.thumb
    push	{lr}
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldrb	r2, [r1, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrh	r1, [r1, #4]
    bl	F_0801AD6C
.L_skip:
    movs	r0, #0
    pop	{r1}
    bx	r1
