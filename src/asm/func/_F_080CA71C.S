.file "_F_080CA71C.S"
.thumb
F_080CA71C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #304
    movs	r0, #1
    mov	sl, r0
    ldr	r1, =StudentRankingScreen
    mov	r9, r1
    mov	r0, r9
    movs	r1, #172
    bl	FastClearMemory
    ldr	r0, =SpecialWinScreen
    bl	SetTextCanvas
    ldr	r0, =ScreenWork
    bl	ClearSprites
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #3
    bl	FastClearMemory
    ldr	r0, =VRAM + 0xB000
    movs	r1, #160
    lsl	r1, r1, #8
    bl	FastClearMemory
    bl	BgResetOffsets
    bl	FadeScreenToBlack
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r0, =SysState
    movs	r2, #186
    lsl	r2, r2, #1
    add	r0, r0, r2
    movs	r5, #0
    mov	r3, sl
    strh	r3, [r0, #0]
    add	r1, #8
    movs	r6, #248
    lsl	r6, r6, #5
    add	r0, r6, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x0000D601
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r3, =0x0000DA02
    add	r0, r3, #0
    strh	r0, [r1, #0]
    add	r1, #2
    sub	r6, #253
    add	r0, r6, #0
    strh	r0, [r1, #0]
    ldr	r0, =VRAM + 0x20
    ldr	r1, =bg_puzzle
    movs	r2, #192
    lsl	r2, r2, #3
    bl	LoadDataInWordChuncks
    movs	r0, #160
    lsl	r0, r0, #19
    ldr	r4, =ui_system_debug_font_pal
    add	r1, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =PLTT + 0x20
    ldr	r1, =bg_puzzle_pal_0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x20
    ldr	r1, =ui_puzzle_selector_arrows
    movs	r2, #16
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r0, =OBJ_PLTT
    add	r1, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_PLTT + 0x20
    ldr	r1, =ui_puzzle_selector_arrows_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0xF800
    ldr	r1, =bg_puzzle_map_0
    ldr	r4, =0x0000141E
    str	r5, [sp, #0]
    add	r2, r4, #0
    movs	r3, #1
    bl	CopyScreenMap
    ldr	r0, =VRAM + 0xF000
    ldr	r1, =bg_puzzle_map_1
    str	r5, [sp, #0]
    add	r2, r4, #0
    movs	r3, #1
    bl	CopyScreenMap
    mov	r6, r9
    add	r6, #132
    ldr	r4, =ui_puzzle_selector_arrows_layout
    ldr	r0, =0x00010001
    mov	r8, r0
    add	r0, r6, #0
    add	r1, r4, #0
    mov	r2, r8
    movs	r3, #1
    bl	ObjAnimeInit
    mov	r5, r9
    add	r5, #152
    add	r0, r5, #0
    add	r1, r4, #0
    mov	r2, r8
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r4, #1
    ldrb	r0, [r5, #19]
    orr	r0, r4
    strb	r0, [r5, #19]
    add	r0, r5, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    ldrb	r1, [r6, #19]
    orr	r4, r1
    strb	r4, [r6, #19]
    add	r0, r6, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    mov	r3, sl
    mov	r2, r9
    strh	r3, [r2, #4]
    movs	r4, #1
    ldr	r6, =SaveData
    mov	r5, r9
.L_loop:
    lsl	r0, r4, #16
    lsr	r0, r0, #16
    bl	F_080CA50C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r6
    ldr	r0, =0x00004CEC
    add	r1, r1, r0
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #29
    cmp	r0, #0
    bge	.L_skip
    movs	r0, #1
    lsl	r0, r4
    ldrh	r1, [r5, #4]
    orr	r0, r1
    strh	r0, [r5, #4]
.L_skip:
    add	r4, #1
    cmp	r4, #14
    ble	.L_loop
    ldr	r7, =StudentRankingScreen
    movs	r3, #0
    strh	r3, [r7, #8]
    ldr	r5, =SysState
    ldr	r2, =SysState_written_exam_correct
    add	r6, r5, r2
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #1
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #21
    lsr	r2, r2, #25
    add	r2, r2, r1
    mov	r9, r2
    ldr	r1, =0x0000020F
    add	r1, r1, r5
    mov	r8, r1
    ldrb	r2, [r1, #0]
    lsr	r1, r2, #3
    movs	r0, #132
    lsl	r0, r0, #2
    add	r5, r5, r0
    movs	r4, #15
    add	r0, r4, #0
    ldrb	r2, [r5, #0]
    and	r0, r2
    lsl	r0, r0, #5
    orr	r0, r1
    mov	r1, r9
    add	r2, r1, r0
    strh	r2, [r7, #10]
    strh	r3, [r7, #12]
    add	r0, sp, #4
    movs	r1, #150
    bl	F_080CA5B0
    bl	F_080CA08C
    mov	r9, r0
    ldrb	r2, [r6, #0]
    lsl	r1, r2, #28
    lsr	r1, r1, #28
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #1
    ldrh	r6, [r6, #0]
    lsl	r1, r6, #21
    lsr	r1, r1, #25
    mov	r3, r8
    ldrb	r3, [r3, #0]
    lsr	r2, r3, #3
    ldrb	r5, [r5, #0]
    and	r4, r5
    lsl	r4, r4, #5
    orr	r4, r2
    add	r2, r4, #0
    bl	F_080C9E24
    movs	r0, #0
    bl	DrawPuzzleWindow
    movs	r0, #24
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r2, =TextState
    movs	r1, #2
    ldrb	r6, [r2, #8]
    orr	r1, r6
    strb	r1, [r2, #8]
    ldr	r3, =font_desc_glyphs
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    ldr	r4, =str_test_results
    add	r0, r4, #0
    bl	GetTextWidth
    add	r1, r0, #0
    movs	r0, #192
    sub	r0, r0, r1
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r1, r0, #1
    add	r0, r1, #0
    movs	r1, #4
    movs	r2, #135
    add	r3, r4, #0
    bl	DrawText
    ldr	r0, =OBJ_VRAM + 0x820
    movs	r1, #0
    bl	CopyTextToObj
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #248
    lsl	r3, r3, #5
    add	r1, r3, #0
.L_loop_2:
    orr	r0, r1
    strh	r0, [r2, #0]
    add	r0, r7, #0
    add	r0, #130
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #22
    lsr	r0, r1, #24
    cmp	r0, #15
    bls	.L_skip_2
    mov	r6, r9
    cmp	r6, #8
    ble	.L_skip_2
    mov	r0, r9
    sub	r0, #8
    lsl	r3, r0, #3
    lsr	r0, r1, #24
    lsl	r0, r0, #3
    sub	r0, #120
    cmp	r3, r0
    ble	.L_skip_3
    lsr	r1, r1, #24
    lsl	r1, r1, #3
    sub	r1, #120
    add	r2, r7, #0
    add	r2, #128
    ldr	r3, =0x000001FF
    add	r0, r3, #0
    and	r1, r0
    ldr	r0, =0xFFFFFE00
    ldrh	r6, [r2, #0]
    and	r0, r6
    b	.L_skip_4
    .ltorg
.L_skip_3:
    add	r2, r7, #0
    add	r2, #128
    ldr	r1, =0x000001FF
    add	r0, r1, #0
    add	r1, r3, #0
    and	r1, r0
    ldr	r0, =0xFFFFFE00
    ldrh	r3, [r2, #0]
    and	r0, r3
.L_skip_4:
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =REG_BG2VOFS
    lsl	r0, r0, #23
    lsr	r0, r0, #23
    strh	r0, [r1, #0]
    sub	r1, #4
    strh	r0, [r1, #0]
.L_skip_2:
    ldr	r2, =SysState
    ldr	r6, =SysState_written_exam_correct
    add	r3, r2, r6
    ldrb	r1, [r3, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #1
    ldrh	r3, [r3, #0]
    lsl	r0, r3, #21
    lsr	r0, r0, #25
    add	r1, r1, r0
    ldr	r3, =0x0000020F
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    lsr	r3, r0, #3
    add	r6, #2
    add	r2, r2, r6
    movs	r0, #15
    ldrb	r2, [r2, #0]
    and	r0, r2
    lsl	r0, r0, #5
    orr	r0, r3
    add	r1, r1, r0
    ldr	r0, =0x0000012B
    cmp	r1, r0
    ble	.L_skip_5
    movs	r0, #9
    bl	PlayMusic
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #10
    bl	PlayMusic
.L_skip_6:
    movs	r0, #1
    add	sp, #304
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
