.file "loadCardTradeScreen.S"
.thumb
LoadCardTradeScreen:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =CardTrade
    ldrh	r0, [r0, #4]
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r0, =CardTrade
    ldrh	r0, [r0, #2]
.L_skip_2:
    mov	sl, r0
    ldr	r0, =UnkRam_0203B0C0
    bl	ClearSprites
    ldr	r0, =ScreenWork
    bl	SetTextCanvas
    bl	FadeScreenToBlack
    bl	BgResetOffsets
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #7
    bl	FastClearMemory
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r0, =SysState
    movs	r1, #186
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r4, #0
    movs	r1, #1
    strh	r1, [r0, #0]
    ldr	r1, =REG_BG0CNT
    movs	r0, #4
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00000105
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r3, =0x00000206
    add	r0, r3, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r5, =0x00000307
    add	r0, r5, #0
    strh	r0, [r1, #0]
    ldr	r0, =PLTT + 0x40
    ldr	r5, =ui_system_debug_font_pal
    add	r1, r5, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r6, =PLTT + 0x50
    strh	r4, [r6, #0]
    movs	r0, #160
    lsl	r0, r0, #19
    ldr	r4, =bg_gray_panels_pal_0
    add	r1, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =PLTT + 0x20
    ldr	r1, =SaveData
    ldr	r2, =SaveData_player + SavePlayer_dorm
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #30
    lsr	r1, r1, #25
    add	r1, #32
    add	r1, r1, r4
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0x4040
    ldr	r1, =bg_gray_panels
    movs	r2, #168
    lsl	r2, r2, #5
    bl	LoadDataInWordChuncks
    ldr	r6, =VRAM + 0x1800
    ldr	r7, =bg_gray_panels_map_0
    mov	r8, r5
    ldr	r1, =0x000003FF
    movs	r5, #19
.L_loop_2:
    add	r3, r6, #0
    movs	r4, #29
.L_loop:
    ldrh	r2, [r7, #0]
    add	r0, r1, #0
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_3
    add	r0, r2, #1
    strh	r0, [r3, #0]
.L_skip_3:
    add	r7, #2
    add	r3, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop
    add	r6, #64
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop_2
    ldr	r0, =OBJ_PLTT + 0x20
    mov	r1, r8
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r6, =OBJ_PLTT + 0x30
    movs	r0, #0
    strh	r0, [r6, #0]
    sub	r6, #34
    ldr	r3, =0x00001CE7
    add	r0, r3, #0
    strh	r0, [r6, #0]
    ldr	r0, =OBJ_PLTT + 0x40
    ldr	r1, =ui_cursor_arrows_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x400
    ldr	r1, =ui_cursor_arrows
    movs	r2, #16
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r4, =UnkRam_02019D80
    ldr	r6, =ui_cursor_arrows_layout
    ldr	r5, =0x00200002
    mov	r8, r5
    add	r0, r4, #0
    add	r1, r6, #0
    mov	r2, r8
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r5, #1
    ldrb	r0, [r4, #19]
    orr	r0, r5
    strb	r0, [r4, #19]
    add	r4, #20
    add	r0, r4, #0
    add	r1, r6, #0
    mov	r2, r8
    movs	r3, #1
    bl	ObjAnimeInit
    ldrb	r0, [r4, #19]
    orr	r5, r0
    strb	r5, [r4, #19]
    ldr	r6, =VRAM + 0x8
    movs	r0, #208
    movs	r5, #0
    movs	r1, #128
    lsl	r1, r1, #6
    mov	r8, r1
.L_loop_4:
    add	r7, r6, #0
    add	r7, #64
    add	r3, r5, #1
    add	r2, r6, #0
    movs	r4, #24
.L_loop_3:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r5, r8
    orr	r1, r5
    strh	r1, [r2, #0]
    add	r2, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_3
    add	r6, r7, #0
    add	r5, r3, #0
    cmp	r5, #1
    ble	.L_loop_4
    movs	r0, #25
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r2, =TextState
.ifdef REGION_JP
    ldr	r0, =SaveData
    movs	r1, #7
    ldrb	r0, [r0, #0]
    and	r1, r0
.else
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    movs	r0, #74
    eor	r1, r0
.endif
    neg	r1, r1
    lsr	r1, r1, #31
.ifdef REGION_JP
    movs	r0, #2
    neg	r0, r0
.else
    sub	r0, #76
.endif
    ldrb	r3, [r2, #8]
    and	r0, r3
    orr	r0, r1
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #8]
    ldr	r1, =font_desc_glyphs
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    ldr	r2, =0x00002008
    ldr	r4, =str_trade_card
    movs	r0, #2
    movs	r1, #3
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #2
    movs	r1, #3
    movs	r2, #7
    add	r3, r4, #0
    bl	DrawText
    ldr	r0, =VRAM + 0x5A00
    movs	r1, #0
    bl	CopyTextToBg
    ldr	r2, =CardTrade
    movs	r1, #5
    neg	r1, r1
    ldrb	r5, [r2, #8]
    and	r1, r5
    strb	r1, [r2, #8]
    mov	r0, sl
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #4
    orr	r1, r0
    strb	r1, [r2, #8]
    ldr	r6, =OBJ_PLTT + 0xE
    ldr	r1, =0x00007FFF
    add	r0, r1, #0
    strh	r0, [r6, #0]
    ldr	r6, =VRAM + 0x1000
    ldr	r7, =bg_gray_panels_map_1
    ldr	r3, =0x000003FF
    movs	r5, #19
.L_loop_6:
    add	r2, r6, #0
    movs	r4, #29
.L_loop_5:
    ldrh	r1, [r7, #0]
    add	r0, r3, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    add	r0, r1, #1
    strh	r0, [r2, #0]
.L_skip_5:
    add	r7, #2
    add	r2, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_5
    add	r6, #64
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop_6
    ldr	r6, =VRAM + 0x10A
    movs	r0, #129
    lsl	r0, r0, #1
    movs	r5, #0
    movs	r2, #128
    lsl	r2, r2, #6
    mov	r8, r2
.L_loop_8:
    add	r7, r6, #0
    add	r7, #64
    add	r3, r5, #1
    add	r2, r6, #0
    movs	r4, #14
.L_loop_7:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r5, r8
    orr	r1, r5
    strh	r1, [r2, #0]
    add	r2, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_7
    add	r6, r7, #0
    add	r5, r3, #0
    cmp	r5, #1
    ble	.L_loop_8
    movs	r0, #15
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r3, =str_selected_cards
    mov	r0, r9
    cmp	r0, #0
    beq	.L_skip_6
.ifdef REGION_JP
    add	r3, #46
.else
    add	r3, #42
.endif
.L_skip_6:
    movs	r0, #2
    movs	r1, #3
    ldr	r2, =0x00002008
    bl	DrawText
    ldr	r3, =str_selected_cards
    mov	r1, r9
    cmp	r1, #0
    beq	.L_skip_7
.ifdef REGION_JP
    add	r3, #46
.else
    add	r3, #42
.endif
.L_skip_7:
    movs	r0, #2
    movs	r1, #3
    movs	r2, #7
    bl	DrawText
    ldr	r0, =VRAM + 0x6040
    movs	r1, #0
    bl	CopyTextToBg
    mov	r0, sl
    bl	ShowTradeCard
.L_skip_4:
    movs	r0, #23
    movs	r1, #4
    movs	r2, #1
    movs	r3, #2
    bl	InitTextCanvasWrap
    ldr	r7, =TextState
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r7, #8]
    and	r0, r2
    strb	r0, [r7, #8]
    ldr	r3, =font_desc_glyphs
    mov	sl, r3
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r0, sl
    ldr	r0, [r0, #0]
    str	r0, [r7, #4]
    ldr	r5, =0x00002008
    mov	r8, r5
    ldr	r3, =str_select_card_2
    mov	r0, r9
    cmp	r0, #0
    beq	.L_skip_8
.ifdef REGION_JP
    ldr	r1, =0xFFFFFED0
.else
    ldr	r1, =0xFFFFFEB8
.endif
    add	r3, r3, r1
.L_skip_8:
    movs	r0, #2
    movs	r1, #5
    mov	r2, r8
    bl	DrawText
    ldr	r3, =str_select_card_2
    mov	r2, r9
    cmp	r2, #0
    beq	.L_skip_9
.ifdef REGION_JP
    ldr	r5, =0xFFFFFED0
.else
    ldr	r5, =0xFFFFFEB8
.endif
    add	r3, r3, r5
.L_skip_9:
    movs	r0, #2
    movs	r1, #5
    movs	r2, #7
    bl	DrawText
    ldr	r3, =str_start_trade
    mov	r0, r9
    cmp	r0, #0
    beq	.L_skip_10
.ifdef REGION_JP
    ldr	r1, =0x00000C28
.else
    ldr	r1, =0x00000AB4
.endif
    add	r3, r3, r1
.L_skip_10:
    movs	r0, #2
    movs	r1, #21
    mov	r2, r8
    bl	DrawText
    ldr	r3, =str_start_trade
    mov	r2, r9
    cmp	r2, #0
    beq	.L_skip_11
.ifdef REGION_JP
    ldr	r5, =0x00000C28
.else
    ldr	r5, =0x00000AB4
.endif
    add	r3, r3, r5
.L_skip_11:
    movs	r0, #2
    movs	r1, #21
    movs	r2, #7
    bl	DrawText
    ldr	r0, =OBJ_VRAM + 0xC00
    movs	r1, #0
    bl	CopyTextToObj
    movs	r0, #26
    movs	r1, #4
    movs	r2, #1
    movs	r3, #2
    bl	InitTextCanvasWrap
    movs	r4, #2
    ldrb	r0, [r7, #8]
    orr	r0, r4
    strb	r0, [r7, #8]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, sl
    ldr	r0, [r1, #0]
    str	r0, [r7, #4]
    ldr	r5, =str_transmitting
    movs	r0, #2
    movs	r1, #3
    mov	r2, r8
    add	r3, r5, #0
    bl	DrawText
    movs	r0, #2
    movs	r1, #3
    movs	r2, #7
    add	r3, r5, #0
    bl	DrawText
    add	r6, r5, #0
.ifdef REGION_JP
    add	r6, #14
.else
    add	r6, #16
.endif
    movs	r0, #2
    movs	r1, #19
    mov	r2, r8
    add	r3, r6, #0
    bl	DrawText
    movs	r0, #2
    movs	r1, #19
    movs	r2, #7
    add	r3, r6, #0
    bl	DrawText
    ldr	r0, =OBJ_VRAM + 0x3C00
    movs	r1, #0
    bl	CopyTextToObj
    movs	r0, #26
.L_loop_9:
    movs	r1, #8
    movs	r2, #1
    movs	r3, #2
    bl	InitTextCanvasWrap
    ldrb	r0, [r7, #8]
    orr	r4, r0
    strb	r4, [r7, #8]
    lsl	r0, r4, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r4, r4, #31
    lsr	r4, r4, #31
    lsl	r4, r4, #3
    add	r0, r0, r4
    add	r0, sl
    ldr	r0, [r0, #0]
    str	r0, [r7, #4]
    add	r4, r5, #0
.ifdef REGION_JP
    add	r4, #26
.else
    add	r4, #36
.endif
    movs	r0, #2
    movs	r1, #3
    mov	r2, r8
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #2
    movs	r1, #3
    movs	r2, #7
    add	r3, r4, #0
    b	.L_skip_12
    .ltorg
.L_skip_12:
    bl	DrawText
.ifdef REGION_JP
    add	r5, #64
.else
    add	r5, #70
.endif
    movs	r0, #2
    movs	r1, #35
    mov	r2, r8
    add	r3, r5, #0
    bl	DrawText
    movs	r0, #2
    movs	r1, #35
    movs	r2, #7
    add	r3, r5, #0
    bl	DrawText
    ldr	r0, =OBJ_VRAM + 0x4C00
    movs	r1, #0
    bl	CopyTextToObj
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r2, #248
    lsl	r2, r2, #5
    add	r0, r2, #0
    ldrh	r3, [r1, #0]
    orr	r0, r3
    strh	r0, [r1, #0]
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
