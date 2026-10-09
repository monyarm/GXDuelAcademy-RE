.file "_F_08048A40.S"
.thumb
    push	{lr}
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldrb	r2, [r1, #1]
    lsl	r0, r2, #27
    lsr	r0, r0, #28
    cmp	r0, #3
    beq	.L_skip_2
    cmp	r0, #4
    bne	.L_skip
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #250
    lsl	r1, r1, #3
    bl	F_0801ABF0
    b	.L_skip
.L_skip_2:
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #250
    lsl	r1, r1, #2
    bl	F_0801AD6C
.L_skip:
    movs	r0, #0
    pop	{r1}
    bx	r1
