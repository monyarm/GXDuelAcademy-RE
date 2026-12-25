.file "cardSelectionOrDisplayHandler.S"
.thumb
CardSelectionOrDisplayHandler:
    push	{r4, r5, r6, lr}
    mov	r6, r8
    push	{r6}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r2, =CardListData
    ldr	r0, =2 * CARD_LIST_HALF_SIZE
    add	r3, r2, r0
    ldr	r0, [r3, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    ldr	r1, =CARD_LIST_HALF_SIZE
    mul	r0, r1
    add	r5, r0, r2
    ldr	r1, =0x0000E18A
    add	r2, r2, r1
    movs	r0, #15
    add	r1, r4, #0
    and	r1, r0
    lsl	r1, r1, #3
    movs	r0, #121
    neg	r0, r0
    ldrb	r6, [r2, #0]
    and	r0, r6
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #1
    ldrb	r3, [r3, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    add	r1, r4, #0
    bl	FillListWithTutorialCards
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r0, #1
    add	r1, r4, #0
    bl	FillListWithEditedDeck
    ldr	r2, =SaveData
    movs	r0, #31
    add	r1, r4, #0
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #63
    neg	r0, r0
    ldrb	r3, [r2, #1]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #1]
.L_skip_2:
    bl	CountListedCards
    ldr	r1, =CardListScreen
    ldr	r6, =CardListScreen_scroll + 0x4
    add	r1, r1, r6
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    bl	DrawSecondListPictures
    b	.L_skip_4
    .ltorg
.L_skip_3:
    bl	ShowSecondListNames
.L_skip_4:
    ldr	r4, =CardListScreen
    ldr	r0, =CardListScreen_related_shown
    add	r1, r4, r0
    movs	r0, #65
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =CardListScreen_no_groups
    add	r2, r4, r3
    movs	r0, #31
    neg	r0, r0
    ldrb	r6, [r2, #0]
    and	r0, r6
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #3
    bl	CopyDeckEditMap
    ldr	r0, =CardListScreen_scroll
    add	r4, r4, r0
    movs	r0, #32
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_5
    bl	DrawFirstListPictures
    b	.L_skip_6
    .ltorg
.L_skip_5:
    bl	ShowFirstListNames
.L_skip_6:
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_scroll + 0x4
    add	r1, r1, r2
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    bl	DrawSecondListPictures
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    bl	ShowSecondListNames
.L_skip_8:
    bl	DrawListTitles
    movs	r0, #0
    bl	DrawChosenCardInfo
    ldr	r4, =CardListScreen + 0x1000
    movs	r1, #128
    lsl	r1, r1, #1
    add	r0, r4, #0
    bl	FastClearMemory
    movs	r3, #224
    lsl	r3, r3, #2
    add	r0, r4, r3
    movs	r1, #192
    lsl	r1, r1, #1
    bl	FastClearMemory
    ldr	r6, =0x000070BE
    add	r0, r5, r6
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r0, =0x00000818
    add	r1, r4, r0
    movs	r0, #63
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =0x000012E8
    add	r0, r5, r3
    add	r6, #2
    mov	r8, r6
    add	r5, r8
    ldr	r1, =0x00000FFF
    ldrh	r0, [r0, #0]
    and	r1, r0
    ldr	r0, =0xFFFFF000
    ldrh	r2, [r5, #0]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
    ldr	r3, =CardListData
    ldr	r0, =2 * CARD_LIST_HALF_SIZE
    add	r6, r3, r0
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r1, r0, #28
    ldr	r2, =CARD_LIST_HALF_SIZE
    add	r4, r1, #0
    mul	r4, r2
    add	r0, r1, #0
    mul	r0, r2
    add	r0, r0, r3
    add	r0, r8
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #18
    add	r0, r0, r3
    add	r4, r4, r0
    add	r0, r4, #0
    bl	DrawChosenCardInfo
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    ldrh	r5, [r5, #0]
    lsl	r1, r5, #20
    lsr	r1, r1, #20
    bl	DrawChosenCardCounts
    add	r0, r4, #0
    bl	LoadChosenCardPicture
    movs	r0, #5
    bl	SetCardMotion
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r1, =0x00000818
    add	r2, r4, r1
    movs	r0, #63
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    movs	r1, #18
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r6, =0x000070C0
    add	r1, r5, r6
    ldr	r2, =0x00000FFF
    add	r0, r2, #0
    ldrh	r3, [r1, #0]
    orr	r0, r3
    strh	r0, [r1, #0]
    ldr	r0, =CardListData
    ldr	r6, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r6
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r4, r0
    ldr	r1, =0x00000806
    add	r0, r0, r1
    ldr	r1, =0xFFFFFC03
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r2, #8
    orr	r1, r2
    strh	r1, [r0, #0]
.L_skip_10:
    bl	DrawCardListCursor
    ldr	r1, =CardListQueue
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
