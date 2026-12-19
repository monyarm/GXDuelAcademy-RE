.file "_F_080B3850.S"
.thumb
F_080B3850:
    push	{lr}
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_unk_180C_0
    add	r1, r1, r0
    movs	r0, #30
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #2
    bne	.L_skip
    add	r0, r2, #0
    bl	F_080B37DC
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r0, r2, #0
    bl	F_080B3788
.L_return:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
