.file "startChoosingCard.S"
.thumb
StartChoosingCard:
    push	{r4, r5, lr}
    ldr	r4, =CardListScreen
    ldr	r0, =CardListScreen_related_shown
    add	r1, r4, r0
    movs	r0, #64
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =CardListScreen_unk_1818_0
    add	r0, r4, r1
    movs	r1, #63
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #22
    orr	r1, r2
    strb	r1, [r0, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r2, =CardListData
    ldr	r5, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r5
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    ldr	r3, =CARD_LIST_HALF_SIZE
    mul	r0, r3
    add	r0, r0, r2
    ldr	r5, =0x000070C0
    add	r0, r0, r5
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    lsr	r1, r1, #28
    mul	r1, r3
    add	r0, r0, r1
    movs	r1, #150
    lsl	r1, r1, #5
    add	r2, r2, r1
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_2
    bl	F_080B4E2C
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r2, =CardListScreen_unk_1818_0
    add	r1, r4, r2
    movs	r0, #63
    neg	r0, r0
    ldrb	r5, [r1, #0]
    and	r0, r5
    strb	r0, [r1, #0]
    movs	r0, #5
    bl	SetCardMotion
    bl	ShowCardAtCursor
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
