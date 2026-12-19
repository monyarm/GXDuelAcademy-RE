.file "_F_0801EDCC.S"
.thumb
F_0801EDCC:
    push	{r4, lr}
    ldr	r1, =UnkRam_020214E0
    ldr	r0, =UnkRam_02021DED - UnkRam_020214E0
    add	r4, r1, r0
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #25
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #128
    lsl	r0, r0, #8
    ldrh	r1, [r1, #0]
    and	r0, r1
    movs	r1, #6
    cmp	r0, #0
    beq	.L_skip_2
    movs	r1, #7
.L_skip_2:
    movs	r0, #0
    bl	F_0800A3E0
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #25
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r1, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
