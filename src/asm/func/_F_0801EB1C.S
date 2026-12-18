.file "_F_0801EB1C.S"
.thumb
F_0801EB1C:
    push	{r4, lr}
    ldr	r4, =UnkRam_020214E0
    ldrh	r0, [r4, #2]
    cmp	r0, #0
    beq	.L_skip
    bl	F_08009E90
    cmp	r0, #0
    beq	.L_return
.L_skip:
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r4, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
