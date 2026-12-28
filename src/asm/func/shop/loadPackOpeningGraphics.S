.file "loadPackOpeningGraphics.S"
.thumb
LoadPackOpeningGraphics:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #8
    bl	FadeScreenToBlack
    bl	BgResetOffsets
    movs	r4, #192
    lsl	r4, r4, #19
    movs	r1, #128
    lsl	r1, r1, #9
    add	r0, r4, #0
    bl	FastClearMemory
    movs	r0, #224
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #3
    bl	FastClearMemory
    ldr	r0, =PasswordTextCanvas
    bl	SetTextCanvas
    ldr	r0, =ScreenTextCanvas
    bl	ClearSprites
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r0, =SysState
    movs	r1, #186
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r1, #1
    strh	r1, [r0, #0]
    ldr	r1, =REG_BG0CNT
    movs	r0, #11
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00004106
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r7, =0x00004385
    add	r0, r7, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00004508
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r0, =VRAM + 0x8040
    ldr	r1, =bg_card_spread
    movs	r2, #128
    lsl	r2, r2, #6
    bl	LoadDataInWordChuncks
    ldr	r0, =PLTT + 0x20
    ldr	r1, =bg_card_spread_pal_0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r2, =bg_card_spread_map_0
    movs	r0, #0
    ldr	r6, =scene_pack_opening_briefcase
    ldr	r7, =0x00001002
    add	r5, r7, #0
.L_loop_2:
    add	r3, r0, #1
    movs	r1, #29
.L_loop:
    ldrh	r7, [r2, #0]
    add	r0, r5, r7
    strh	r0, [r4, #0]
    add	r2, #2
    add	r4, #2
    sub	r1, #1
    cmp	r1, #0
    bge	.L_loop
    add	r4, #4
    add	r0, r3, #0
    cmp	r0, #19
    ble	.L_loop_2
    ldr	r0, =VRAM + 0x1000
    movs	r1, #2
    str	r1, [sp, #0]
    str	r6, [sp, #4]
    movs	r1, #1
    movs	r2, #0
    movs	r3, #2
    bl	CardPileBackgroundLoad
    ldr	r0, =VRAM + 0x2800
    movs	r2, #128
    lsl	r2, r2, #2
    movs	r1, #129
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    ldr	r1, =scene_pack_opening_controls
    str	r1, [sp, #4]
    movs	r1, #3
    movs	r3, #4
    bl	CardPileBackgroundLoad
    ldr	r1, =REG_BG3HOFS
    ldr	r0, =ShopState
    add	r0, #118
    ldrh	r2, [r0, #0]
    lsr	r0, r2, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    movs	r7, #136
    lsl	r7, r7, #1
    add	r0, r0, r7
    strh	r0, [r1, #0]
    ldr	r0, =OBJ_VRAM + 0x40
    ldr	r1, =ui_card_info_frame_small
    movs	r2, #8
    movs	r3, #8
    bl	LoadTiles2D
    ldr	r4, =OBJ_PLTT
    ldr	r1, =ui_pack_card_backs_pal
    add	r0, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x240
    ldr	r1, =ui_pack_opening_bits
    movs	r2, #3
    movs	r3, #1
    bl	LoadTiles2D
    ldr	r1, =fx_transition_patterns_pal
    add	r0, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x140
    ldr	r1, =ui_pack_card_backs
    movs	r2, #8
    movs	r3, #8
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x2200
    ldr	r1, =fx_transition_patterns
    movs	r2, #16
    movs	r3, #16
    bl	LoadTiles2D
    ldr	r4, =PackOpening + PackOpening_glows
    ldr	r1, =fx_transition_patterns_layout
    movs	r2, #136
    lsl	r2, r2, #17
    add	r0, r4, #0
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r0, #1
    ldrb	r1, [r4, #19]
    orr	r0, r1
    strb	r0, [r4, #19]
    movs	r0, #127
    ldrb	r2, [r4, #18]
    and	r0, r2
    strb	r0, [r4, #18]
    add	r6, r4, #0
    add	r5, r6, #0
    add	r5, #20
    movs	r4, #3
.L_loop_3:
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r2, #20
    bl	LoadDataInWordChuncks
    add	r5, #20
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_3
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r7, #248
    lsl	r7, r7, #5
    add	r0, r7, #0
    strh	r0, [r1, #0]
    add	sp, #8
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
