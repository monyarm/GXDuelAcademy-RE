.file "_F_080B4C58.S"
.thumb
F_080B4C58:
    push	{lr}
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_1818_0
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #27
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #12
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_080B2508
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
