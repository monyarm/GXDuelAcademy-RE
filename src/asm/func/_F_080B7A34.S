.file "_F_080B7A34.S"
.thumb
F_080B7A34:
    push	{r4, r5, r6, r7, lr}
    ldr	r4, =CardListScreen
    ldr	r0, =CardListScreen_unk_1901
    add	r6, r4, r0
    ldrb	r2, [r6, #0]
    cmp	r2, #0
    beq	.L_skip
    cmp	r2, #1
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    ldr	r1, =CardListQueue
    movs	r0, #1
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    ldr	r7, =CardListScreen_unk_1818_0
    add	r1, r4, r7
    movs	r0, #63
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    add	r7, #234
    add	r0, r4, r7
    strb	r2, [r0, #0]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
    movs	r0, #8
    bl	DrawSortOrderBox
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r0, =CardListScreen_unk_1902
    add	r5, r4, r0
    ldrb	r1, [r5, #0]
    cmp	r1, #8
    bls	.L_skip_4
    ldr	r2, =CardListData
    ldr	r3, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r3
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    ldr	r3, =CARD_LIST_HALF_SIZE
    mul	r0, r3
    add	r0, r0, r2
    ldr	r7, =0x000070C0
    add	r0, r0, r7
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
    bne	.L_skip_5
    ldr	r2, =CardListScreen_unk_1818_0
    add	r0, r4, r2
    movs	r1, #63
    neg	r1, r1
    ldrb	r3, [r0, #0]
    and	r1, r3
    movs	r2, #18
    orr	r1, r2
    strb	r1, [r0, #0]
.L_skip_5:
    ldr	r0, =CardListQueue
    movs	r1, #2
    neg	r1, r1
    ldrb	r7, [r0, #0]
    and	r1, r7
    strb	r1, [r0, #0]
    movs	r0, #0
    strb	r0, [r6, #0]
    strb	r0, [r5, #0]
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_4:
    movs	r0, #8
    ldrb	r1, [r5, #0]
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	DrawSortOrderBox
    ldrb	r0, [r5, #0]
    add	r0, #1
    strb	r0, [r5, #0]
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
