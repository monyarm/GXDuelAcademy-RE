.file "_F_080B4B78.S"
.thumb
F_080B4B78:
    push	{lr}
    ldr	r2, =CardListScreen
    ldr	r1, =CardListScreen_unk_1818_0
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #27
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =0x0000180D
    add	r3, r2, r0
    ldrb	r1, [r3, #0]
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #5
    neg	r0, r0
    and	r0, r1
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r3, #0]
    ldr	r3, =0x0000180E
    add	r1, r2, r3
    ldr	r0, =0xFFFFFE03
    ldrh	r3, [r1, #0]
    and	r0, r3
    strh	r0, [r1, #0]
    ldr	r0, =CardListScreen_unk_180C_0
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, =~CardListScreen_unk_180C_11_MASK
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r1, =CardListData
    ldr	r2, =0x0000E189
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #28
    add	r3, r1, #0
    cmp	r0, #1
    beq	.L_skip_3
    cmp	r0, #3
    beq	.L_skip_4
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =0x0000E18A
    add	r1, r3, r0
    movs	r0, #120
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #56
    bne	.L_skip_4
    movs	r0, #0
    bl	F_080B9D58
.L_skip_2:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_4:
    ldr	r1, =0x0000E188
    add	r0, r3, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    add	r1, r0, #0
    ldr	r2, =CARD_LIST_HALF_SIZE
    mul	r1, r2
    add	r1, r1, r3
    sub	r2, #4
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #20
    lsr	r1, r1, #20
    bl	GetCardListCard
    add	r1, r0, #0
    movs	r0, #24
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
