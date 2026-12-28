.file "switchOpenedPack.S"
.thumb
SwitchOpenedPack:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    movs	r0, #0
    mov	r8, r0
    movs	r7, #0
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =PackOpening
    ldr	r3, =PackOpening_single_pack
    add	r1, r2, r3
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    add	r5, r2, #0
    cmp	r0, #0
    bne	.L_skip
    movs	r1, #189
    lsl	r1, r1, #5
    add	r0, r5, r1
    ldrb	r1, [r0, #0]
    movs	r4, #0
    ldr	r6, =ShopState + ShopState_basket
    b	.L_skip_2
    .ltorg
.L_loop:
    lsl	r0, r1, #1
    add	r0, r0, r6
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_3
    add	r4, #1
.L_skip_2:
    cmp	r4, #PACK_COUNT
    bgt	.L_skip_3
    movs	r2, #189
    lsl	r2, r2, #5
    add	r0, r5, r2
    ldrb	r0, [r0, #0]
    sub	r0, r0, r4
    add	r0, #PACK_COUNT
    movs	r1, #PACK_COUNT + 1
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    cmp	r1, #PACK_COUNT
    bne	.L_loop
.L_skip_3:
    movs	r3, #189
    lsl	r3, r3, #5
    add	r2, r5, r3
    ldrb	r0, [r2, #0]
    cmp	r0, r1
    beq	.L_skip
    movs	r4, #0
    strb	r1, [r2, #0]
    movs	r0, #2
    mov	r8, r0
    ldrb	r0, [r2, #0]
    bl	RenderCardPackTiles
    movs	r0, #0
    bl	MapPackCardPicture
    ldr	r1, =PackOpening_animation_state + 0x1
    add	r2, r5, r1
    movs	r0, #1
    ldrb	r3, [r2, #0]
    and	r0, r3
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =PackOpening_unused_17A8_1
    add	r1, r5, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =PackOpening_animation_timer
    add	r0, r5, r3
    strh	r4, [r0, #0]
    movs	r7, #1
.L_skip:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r2, =PackOpening
    ldr	r3, =PackOpening_single_pack
    add	r1, r2, r3
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    add	r5, r2, #0
    cmp	r0, #0
    bne	.L_skip_4
    movs	r1, #189
    lsl	r1, r1, #5
    add	r0, r5, r1
    ldrb	r1, [r0, #0]
    movs	r4, #0
    ldr	r6, =ShopState + ShopState_basket
    b	.L_skip_5
    .ltorg
.L_loop_2:
    lsl	r0, r1, #1
    add	r0, r0, r6
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_6
    add	r4, #1
.L_skip_5:
    cmp	r4, #PACK_COUNT
    bgt	.L_skip_6
    movs	r2, #189
    lsl	r2, r2, #5
    add	r0, r5, r2
    ldrb	r0, [r0, #0]
    add	r0, r0, r4
    add	r0, #1
    movs	r1, #PACK_COUNT + 1
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    cmp	r1, #PACK_COUNT
    bne	.L_loop_2
.L_skip_6:
    movs	r3, #189
    lsl	r3, r3, #5
    add	r2, r5, r3
    ldrb	r0, [r2, #0]
    cmp	r0, r1
    beq	.L_skip_4
    movs	r4, #0
    strb	r1, [r2, #0]
    movs	r0, #3
    mov	r8, r0
    ldrb	r0, [r2, #0]
    bl	RenderCardPackTiles
    movs	r0, #2
    bl	MapPackCardPicture
    ldr	r1, =PackOpening_animation_state + 0x1
    add	r2, r5, r1
    movs	r0, #1
    ldrb	r3, [r2, #0]
    and	r0, r3
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =PackOpening_unused_17A8_1
    add	r1, r5, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =PackOpening_animation_timer
    add	r0, r5, r3
    strh	r4, [r0, #0]
    movs	r7, #1
.L_skip_4:
    cmp	r7, #0
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    ldr	r1, =0x000002BB
    add	r0, r1, #0
    bl	HideOamEntriesInTileRange
    bl	ListOpenedCards
    bl	DrawSortIcon
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_scroll
    add	r1, r1, r0
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    bl	DrawFirstListPictures
    b	.L_skip_10
    .ltorg
.L_skip_9:
    bl	ShowFirstListNames
.L_skip_10:
    ldr	r0, =PackOpening
    movs	r1, #189
    lsl	r1, r1, #5
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	DrawPackListTitle
    ldr	r5, =CardListData
    ldr	r2, =CardListHalf_chosen
    add	r0, r5, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    movs	r3, #150
    lsl	r3, r3, #5
    add	r1, r5, r3
    add	r0, r0, r1
    ldrh	r4, [r0, #0]
    movs	r0, #0
    bl	PlaySfx
    cmp	r4, #0
    bne	.L_skip_11
    bl	StartOpenedCardList
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_11:
    ldr	r6, =CardListScreen
    ldr	r0, =CardListData_tutorial
    add	r5, r5, r0
    ldr	r0, [r5, #0]
    lsl	r1, r0, #13
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r2, =CardListScreen_scroll
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    sub	r3, r4, #5
    cmp	r0, r3
    ble	.L_skip_12
    cmp	r4, #5
    bhi	.L_skip_13
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    add	r0, r0, r2
    ldr	r1, [r0, #0]
    ldr	r2, =~CardListScroll_top_MASK
    and	r1, r2
    str	r1, [r0, #0]
    ldr	r0, [r5, #0]
    lsl	r1, r0, #13
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r2, =CardListScreen_scroll + CardListScroll_cursor
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    cmp	r0, r4
    bcc	.L_skip_12
    lsr	r1, r1, #28
    lsl	r1, r1, #2
    add	r1, r1, r6
    sub	r2, r4, #1
    ldr	r3, =CardListScreen_scroll + CardListScroll_cursor
    add	r1, r1, r3
    movs	r0, #255
    and	r2, r0
    lsl	r2, r2, #2
    ldr	r0, =~CardListScroll_cursor_MASK
    ldrh	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    strh	r0, [r1, #0]
    b	.L_skip_12
    .ltorg
.L_skip_13:
    lsr	r1, r1, #28
    lsl	r1, r1, #2
    add	r1, r1, r6
    add	r1, r1, r2
    lsl	r3, r3, #20
    lsr	r3, r3, #14
    ldr	r0, [r1, #0]
    ldr	r2, =~CardListScroll_top_MASK
    and	r0, r2
    orr	r0, r3
    str	r0, [r1, #0]
.L_skip_12:
    bl	ShowOpenedCardAtCursor
    mov	r0, r8
    bl	SetCardMotion
    ldr	r0, =PackOpening
    ldr	r1, =PackOpening_single_pack
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r2, =~PackOpening_list_step_MASK
    and	r1, r2
    str	r1, [r0, #0]
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_8:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
