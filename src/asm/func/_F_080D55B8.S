.file "_F_080D55B8.S"
.thumb
F_080D55B8:
    push	{r4, r5, r6, lr}
    bl	FadeScreenToBlack
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #9
    bl	FastClearMemory
    movs	r0, #224
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #3
    bl	FastClearMemory
    bl	BgResetOffsets
    ldr	r3, =REG_IME
    movs	r4, #0
    strh	r4, [r3, #0]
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
    ldr	r0, =PasswordTextCanvas
    bl	SetTextCanvas
    ldr	r0, =ScreenTextCanvas
    bl	ClearSprites
    bl	LoadCardListTextColors
    bl	F_080D474C
    bl	LoadPackListSprites
    movs	r0, #128
    lsl	r0, r0, #19
    strh	r4, [r0, #0]
    ldr	r0, =SysState
    movs	r1, #186
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r1, #1
    strh	r1, [r0, #0]
    ldr	r1, =REG_BG3CNT
    movs	r0, #6
    strh	r0, [r1, #0]
    sub	r1, #2
    movs	r2, #133
    lsl	r2, r2, #1
    add	r0, r2, #0
    strh	r0, [r1, #0]
    sub	r1, #2
    ldr	r2, =0x0000038B
    add	r0, r2, #0
    strh	r0, [r1, #0]
    sub	r1, #2
    ldr	r2, =0x00000209
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r0, #1
    bl	LoadListCornerTiles
    bl	LoadDeckScreenBackground
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_scroll
    add	r1, r1, r0
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    bl	DrawFirstListPictures
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    bl	ShowFirstListNames
.L_skip_2:
    ldr	r4, =PackOpening
    movs	r1, #189
    lsl	r1, r1, #5
    add	r5, r4, r1
    ldrb	r0, [r5, #0]
    bl	DrawPackListTitle
    ldr	r1, =REG_BG1VOFS
    movs	r0, #217
    strh	r0, [r1, #0]
    ldr	r2, =REG_BG1HOFS
    ldr	r1, =0x000017A6
    add	r0, r4, r1
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #1
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    movs	r0, #244
    sub	r0, r0, r1
    strh	r0, [r2, #0]
    ldrb	r0, [r5, #0]
    bl	RenderCardPackTiles
    movs	r0, #1
    bl	MapPackCardPicture
    bl	DrawSortIcon
    ldr	r2, =0x000017A4
    add	r4, r4, r2
    ldr	r0, [r4, #0]
    movs	r1, #255
    lsl	r1, r1, #9
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #2
    cmp	r0, r1
    bne	.L_skip_3
    ldr	r2, =CardListData
    ldr	r1, =2 * CardListHalf_SIZE
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    ldr	r1, =CardListHalf_SIZE
    mul	r0, r1
    add	r0, r0, r2
    ldr	r2, =0x000070C0
    add	r0, r0, r2
    ldr	r1, [r0, #0]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    movs	r0, #0
    bl	LoadListButton
    b	.L_skip_4
    .ltorg
.L_skip_3:
    ldr	r4, =CardListData
    ldr	r1, =2 * CardListHalf_SIZE
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r1, r0, #28
    ldr	r2, =CardListHalf_SIZE
    add	r5, r1, #0
    mul	r5, r2
    add	r0, r1, #0
    mul	r0, r2
    add	r0, r0, r4
    ldr	r6, =0x000070C0
    add	r0, r0, r6
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #18
    add	r0, r0, r4
    add	r5, r5, r0
    add	r0, r5, #0
    bl	DrawChosenCardInfo
    add	r4, r4, r6
    ldrh	r4, [r4, #0]
    lsl	r0, r4, #20
    lsr	r0, r0, #20
    bl	DrawCountOfRow
    add	r0, r5, #0
    bl	LoadChosenCardPicture
.L_skip_4:
    ldr	r0, =SysState
    movs	r2, #242
    lsl	r2, r2, #1
    add	r1, r0, r2
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_5
    ldr	r0, =CopyCardListMaps+1
    str	r0, [r1, #0]
.L_skip_5:
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r2, #248
    lsl	r2, r2, #5
    add	r0, r2, #0
    strh	r0, [r1, #0]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
