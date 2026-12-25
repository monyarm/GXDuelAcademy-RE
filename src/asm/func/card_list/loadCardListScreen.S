.file "loadCardListScreen.S"
.thumb
LoadCardListScreen:
    push	{r4, r5, r6, lr}
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6}
    bl	FadeScreenToBlack
    ldr	r4, =CardListScreen
    ldr	r0, =CardListScreen_rows_blended
    add	r1, r4, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #9
    bl	FastClearMemory
    bl	BgResetOffsets
    ldr	r3, =REG_IME
    movs	r5, #0
    strh	r5, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =IrqHandlerTable
    ldr	r0, =CardListVCount+1
    str	r0, [r1, #4]
    movs	r0, #1
    strh	r0, [r3, #0]
    ldr	r0, =ScreenWork
    bl	SetTextCanvas
    ldr	r0, =UnkRam_0203B0C0
    bl	ClearSprites
    bl	LoadCardListTextColors
    bl	F_080AD6D4
    bl	LoadDuelUiGraphics080ad728
    movs	r0, #128
    lsl	r0, r0, #19
    strh	r5, [r0, #0]
    ldr	r0, =SysState
    movs	r3, #186
    lsl	r3, r3, #1
    add	r0, r0, r3
    movs	r1, #1
    strh	r1, [r0, #0]
    ldr	r1, =REG_BG3CNT
    movs	r0, #7
    strh	r0, [r1, #0]
    sub	r1, #2
    movs	r2, #133
    lsl	r2, r2, #1
    add	r0, r2, #0
    strh	r0, [r1, #0]
    sub	r1, #4
    add	r3, #149
    add	r0, r3, #0
    strh	r0, [r1, #0]
    movs	r0, #11
    bl	F_080AD53C
    ldr	r0, =VRAM + 0x4000
    ldr	r1, =bg_deck_edit
    movs	r2, #128
    lsl	r2, r2, #6
    bl	LoadDataInWordChuncks
    ldr	r0, =PLTT + 0x20
    ldr	r2, =CardListScreen_unk_1903_0
    add	r1, r4, r2
    ldrb	r1, [r1, #0]
    lsl	r2, r1, #30
    lsr	r2, r2, #30
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #5
    ldr	r2, =bg_deck_edit_palettes
    add	r1, r1, r2
    movs	r2, #96
    bl	LoadDataInWordChuncks
    bl	LoadDeckEditBackground
    bl	F_080B8244
    ldr	r3, =CardListScreen_scroll
    add	r4, r4, r3
    movs	r0, #32
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip
    bl	DrawFirstListPictures
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    bl	ShowFirstListNames
.L_skip_2:
    ldr	r0, =CardListData
    ldr	r1, =0x0000E189
    add	r0, r0, r1
    movs	r1, #120
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #8
    beq	.L_skip_3
    cmp	r1, #24
    bne	.L_skip_4
.L_skip_3:
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_scroll + 0x4
    add	r1, r1, r2
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    bl	DrawSecondListPictures
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    bl	ShowSecondListNames
.L_skip_4:
    bl	F_080B84CC
    ldr	r1, =CardListScreen
    ldr	r3, =CardListScreen_rows_blended
    add	r1, r1, r3
    movs	r0, #62
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #2
    bne	.L_skip_6
    ldr	r2, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    ldr	r1, =CARD_LIST_HALF_SIZE
    mul	r0, r1
    add	r0, r0, r2
    ldr	r2, =0x000070C0
    add	r0, r0, r2
    ldr	r1, [r0, #0]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    movs	r0, #0
    bl	LoadListButton
    b	.L_skip_7
    .ltorg
.L_skip_6:
    ldr	r5, =CardListData
    ldr	r3, =2 * CARD_LIST_HALF_SIZE
    add	r3, r3, r5
    mov	r9, r3
    ldr	r0, [r3, #0]
    lsl	r0, r0, #13
    lsr	r1, r0, #28
    ldr	r4, =CARD_LIST_HALF_SIZE
    add	r6, r1, #0
    mul	r6, r4
    add	r0, r1, #0
    mul	r0, r4
    add	r0, r0, r5
    ldr	r1, =0x000070C0
    mov	r8, r1
    add	r0, r8
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #18
    add	r0, r0, r5
    add	r6, r6, r0
    add	r0, r6, #0
    bl	DrawChosenCardInfo
    mov	r2, r9
    ldr	r1, [r2, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r1, r5
    add	r1, r8
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #20
    lsr	r1, r1, #20
    bl	DrawChosenCardCounts
    add	r0, r6, #0
    bl	LoadChosenCardPicture
.L_skip_7:
    movs	r0, #128
    lsl	r0, r0, #19
    ldrh	r1, [r0, #0]
    movs	r3, #224
    lsl	r3, r3, #5
    add	r2, r3, #0
    orr	r1, r2
    strh	r1, [r0, #0]
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
