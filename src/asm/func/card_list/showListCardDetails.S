.file "showListCardDetails.S"
.thumb
ShowListCardDetails:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r6, =CardListData
    ldr	r0, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r6
    mov	r9, r0
    ldr	r1, =CARD_LIST_HALF_SIZE
    mov	r8, r1
    ldr	r5, =CardListScreen
    ldr	r2, =CardListScreen_box_step
    add	r7, r5, r2
    ldrb	r4, [r7, #0]
    cmp	r4, #2
    beq	.L_skip
    cmp	r4, #2
    bgt	.L_skip_2
    cmp	r4, #0
    beq	.L_skip_3
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r4, #3
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    b	.L_return
.L_skip_3:
    ldr	r1, =CardListScreen_card_motion
    add	r0, r5, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bls	.L_skip_6
    bl	DrawCardListSprites
    b	.L_return
    .ltorg
.L_skip_6:
    ldr	r2, =CardListScreen_rows_blended
    add	r0, r5, r2
    movs	r1, #2
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    strb	r1, [r0, #0]
    bl	FadeOutCardList
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_return
.L_skip_7:
    mov	r1, r9
    ldr	r0, [r1, #0]
    lsl	r0, r0, #13
    lsr	r1, r0, #28
    mov	r2, r8
    mul	r2, r1
    add	r1, r2, #0
    lsr	r0, r0, #28
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r0, r0, r6
    ldr	r2, =0x000070C0
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #18
    add	r0, r0, r6
    add	r5, r1, r0
    ldr	r3, =REG_IME
    strh	r4, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    strh	r0, [r3, #0]
    ldr	r0, [r5, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #21
    ldr	r2, =UnkRam_0203B0C0
    ldr	r3, =ScreenWork
    movs	r1, #0
    bl	OpenCardDetailScreen
    ldr	r0, =0x0000E189
    add	r1, r6, r0
    movs	r0, #120
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #40
    bne	.L_skip_8
    ldr	r0, [r5, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    bl	ShowTokenAt
.L_skip_8:
    movs	r0, #0
    bl	SetCardMotion
    movs	r0, #2
    strb	r0, [r7, #0]
    b	.L_return
    .ltorg
.L_skip:
    bl	RunCardDetailScreen
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_return
    ldr	r2, =0x000018D8
    add	r1, r5, r2
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r1, =0x000018DA
    add	r0, r5, r1
    ldrb	r1, [r0, #0]
    movs	r0, #1
    bl	SetListRowHBlank
.L_skip_9:
    ldr	r2, =0x0000E189
    add	r1, r6, r2
    movs	r0, #120
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #40
    bne	.L_skip_10
    bl	LoadDuelCardList
    b	.L_skip_11
    .ltorg
.L_skip_10:
    bl	LoadCardListScreen
.L_skip_11:
    movs	r0, #0
    bl	SetCardMotion
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_box_step
    add	r0, r0, r1
    movs	r1, #3
    strb	r1, [r0, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    bl	FadeInCardList
    cmp	r0, #0
    beq	.L_return
    movs	r0, #0
    strb	r0, [r7, #0]
    ldr	r2, =0x00001818
    add	r1, r5, r2
    sub	r0, #63
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #5
    bl	SetCardMotion
    bl	DrawCardListCursor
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
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
