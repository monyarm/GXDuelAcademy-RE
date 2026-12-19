.file "_F_080B6548.S"
.thumb
F_080B6548:
    push	{lr}
    ldr	r0, =REG_VCOUNT
    ldrh	r0, [r0, #0]
    sub	r0, #111
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #48
    bhi	.L_skip
    ldr	r2, =CardListScreen
    ldr	r0, =CardListScreen_unk_18EA_0
    add	r1, r2, r0
    movs	r0, #15
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =REG_BLDY
    movs	r0, #0
    strh	r0, [r1, #0]
.L_skip_2:
    ldr	r0, =CardListScreen_unk_18D8_0
    add	r1, r2, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_return
    bl	F_080AF5D8
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_18EA_0
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #15
    and	r0, r2
    cmp	r0, #0
    beq	.L_return
    ldr	r1, =REG_BLDY
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    strh	r0, [r1, #0]
.L_return:
    pop	{r0}
    bx	r0
    .ltorg
