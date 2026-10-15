.file "_F_08091DC8.S"
.thumb
    push	{lr}
    lsl	r0, r0, #24
    lsr	r3, r0, #24
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, =DuelFieldState
    ldrb	r0, [r0, #3]
    lsl	r0, r0, #29
    lsr	r0, r0, #30
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_return
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_4
    b	.L_return
.L_skip_3:
    add	r0, r3, #0
    bl	F_0807CCE0
    b	.L_return
.L_skip:
    add	r0, r3, #0
    bl	F_0807AD7C
    b	.L_return
.L_skip_4:
    add	r0, r3, #0
    bl	F_0807F6D0
.L_return:
    pop	{r0}
    bx	r0
