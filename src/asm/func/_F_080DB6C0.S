.file "_F_080DB6C0.S"
.thumb
F_080DB6C0:
    push	{r4, r5, lr}
    ldr	r4, =UnkRam_02019E60
    ldrb	r5, [r4, #3]
    cmp	r5, #0
    beq	.L_skip
    cmp	r5, #1
    beq	.L_skip_2
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r0, r4, #0
    add	r0, #88
    bl	F_080E4784
    add	r0, r4, #0
    add	r0, #100
    ldrb	r0, [r0, #0]
    cmp	r0, #63
    bls	.L_skip_3
    ldr	r1, =REG_BLDCNT
    movs	r0, #255
    strh	r0, [r1, #0]
    ldr	r0, =REG_BLDY
    strh	r5, [r0, #0]
    ldrb	r0, [r4, #3]
    add	r0, #1
    strb	r0, [r4, #3]
    movs	r0, #26
    bl	F_080E6D88
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r0, r4, #0
    add	r0, #88
    bl	F_080E4784
    ldrb	r0, [r4, #4]
    add	r0, #1
    strb	r0, [r4, #4]
    lsl	r0, r0, #24
    lsr	r0, r0, #25
    bl	F_080DB4B0
    ldrb	r0, [r4, #4]
    cmp	r0, #47
    bls	.L_skip_4
    ldr	r1, =REG_BLDY
    sub	r0, #48
    strh	r0, [r1, #0]
.L_skip_4:
    ldrb	r0, [r4, #4]
    cmp	r0, #63
    bls	.L_skip_3
    ldrb	r0, [r4, #3]
    add	r0, #1
    strb	r0, [r4, #3]
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
