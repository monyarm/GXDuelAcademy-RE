.file "_F_0801EB48.S"
.thumb
F_0801EB48:
    push	{lr}
    bl	F_08009EA0
    cmp	r0, #0
    beq	.L_return
    ldr	r1, =UnkRam_020214E0
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r1, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_return:
    pop	{r0}
    bx	r0
    .ltorg
