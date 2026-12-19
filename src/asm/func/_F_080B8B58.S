.file "_F_080B8B58.S"
.thumb
F_080B8B58:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    add	r1, r2, #0
    ldr	r0, =CardListScreen
    ldr	r3, =CardListScreen_unk_18DE_0
    add	r4, r0, r3
    ldrh	r3, [r4, #0]
    movs	r5, #15
    add	r0, r5, #0
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip
    cmp	r2, #0
    beq	.L_return
    cmp	r2, #4
    beq	.L_return
    ldr	r0, =0xFFFF & ~CardListScreen_unk_18DE_0_MASK
    and	r0, r3
    movs	r1, #5
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    cmp	r1, #5
    beq	.L_return
    ldr	r0, =0xFFFF & ~CardListScreen_unk_18DE_0_MASK
    and	r0, r3
    and	r1, r5
.L_skip_2:
    orr	r0, r1
    strh	r0, [r4, #0]
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
