.file "_F_0801C4F4.S"
.thumb
F_0801C4F4:
    push	{lr}
    ldr	r0, =UnkRam_020214E0
    ldrh	r2, [r0, #0]
    lsr	r1, r2, #15
    ldrh	r2, [r0, #2]
    ldrh	r3, [r0, #4]
    ldrh	r0, [r0, #6]
    cmp	r0, #0
    beq	.L_skip
    add	r0, r1, #0
    movs	r1, #2
    bl	F_0800E918
    b	.L_skip_2
    .ltorg
.L_skip:
    add	r0, r2, #0
    bl	F_0800EAC4
.L_skip_2:
    ldr	r1, =UnkRam_020214E0
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r1, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    pop	{r0}
    bx	r0
    .ltorg
