.file "_F_080B58B4.S"
.thumb
F_080B58B4:
    push	{r4, r5, r6, lr}
    ldr	r2, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    ldr	r1, =CARD_LIST_HALF_SIZE
    mul	r0, r1
    add	r6, r0, r2
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_unk_1901
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    add	r5, r1, #0
    cmp	r0, #4
    bls	.L_skip
    b	.L_return
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case:
    ldr	r1, =0x000018DE
    add	r0, r5, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bls	.L_skip_2
    bl	DrawCardListSprites
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r2, =0x00001818
    add	r0, r5, r2
    movs	r1, #2
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    strb	r1, [r0, #0]
    bl	F_080B06CC
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_return
.L_skip_3:
    ldr	r3, =REG_IME
    movs	r0, #0
    strh	r0, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r4, #1
    strh	r4, [r3, #0]
    ldr	r0, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    ldr	r2, =0x000070C0
    add	r1, r6, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #20
    lsr	r1, r1, #20
    bl	GetCardListCard
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r3, =SaveData
    sub	r2, r0, #1
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #2
    add	r3, #8
    add	r1, r1, r3
    ldr	r1, [r1, #0]
    movs	r2, #0
    bl	F_0808C658
    movs	r0, #0
    bl	F_080B8B58
    ldr	r1, =0x00001901
    add	r0, r5, r1
    strb	r4, [r0, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    bl	F_0808CBF4
    cmp	r0, #0
    beq	.L_return
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_unk_1901
    add	r0, r0, r2
    movs	r1, #2
    strb	r1, [r0, #0]
    b	.L_return
    .ltorg
.L_case_3:
    bl	F_0808CC3C
    cmp	r0, #0
    beq	.L_return
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_1901
    add	r0, r0, r1
    movs	r1, #3
    strb	r1, [r0, #0]
    b	.L_return
    .ltorg
.L_case_4:
    movs	r0, #0
    bl	CloseActivationSettings
    cmp	r0, #0
    beq	.L_return
    ldr	r4, =CardListScreen
    ldr	r2, =CardListScreen_unk_18D8_0
    add	r1, r4, r2
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, =CardListScreen_unk_18DA
    add	r0, r4, r1
    ldrb	r1, [r0, #0]
    movs	r0, #1
    bl	F_080AF4E8
.L_skip_4:
    bl	F_080BA09C
    movs	r0, #0
    bl	F_080B8B58
    ldr	r2, =CardListScreen_unk_1901
    add	r1, r4, r2
    movs	r0, #4
    strb	r0, [r1, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    bl	F_080B056C
    cmp	r0, #0
    beq	.L_return
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_unk_1901
    add	r2, r1, r0
    movs	r0, #0
    strb	r0, [r2, #0]
    ldr	r2, =CardListScreen_unk_1818_0
    add	r1, r1, r2
    sub	r0, #63
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #5
    bl	F_080B8B58
    bl	F_080B986C
    ldr	r2, =CardListQueue
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFF807FF
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r0, =0xFFFFF807
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
