.file "loadDuelField.S"
.thumb
LoadDuelField:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    ldr	r0, =ScreenWork
    bl	ClearSprites
    ldr	r0, =SpecialWinScreen
    bl	SetTextCanvas
    bl	FadeScreenToBlack
    movs	r5, #192
    lsl	r5, r5, #19
    movs	r1, #128
    lsl	r1, r1, #6
    add	r0, r5, #0
    bl	FastClearMemory
    ldr	r0, =VRAM + 0x4000
    movs	r1, #128
    lsl	r1, r1, #4
    bl	FastClearMemory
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
    movs	r0, #12
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00000105
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00000206
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x0000030E
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r0, #160
    lsl	r0, r0, #19
    ldr	r4, =ui_duel_number_glyphs_pal_token
    add	r1, r4, #0
    movs	r2, #224
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_PLTT
    add	r1, r4, #0
    movs	r2, #224
    bl	LoadDataInWordChuncks
    ldr	r0, =PLTT + 0x100
    ldr	r2, =duel_field_palettes
    ldr	r1, =DuelFieldState
    ldrh	r1, [r1, #8]
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0xC000
    movs	r1, #64
    bl	FastClearMemory
    ldr	r0, =VRAM + 0xC040
    ldr	r1, =ui_duel_number_glyphs
    movs	r2, #248
    lsl	r2, r2, #3
    bl	LoadDataInWordChuncks
    bl	GetRoomFrameTiles
    add	r4, r0, #0
    lsl	r4, r4, #16
    ldr	r0, =VRAM + 0xC800
    ldr	r1, =room_frame_tiles_table
    lsr	r4, r4, #14
    add	r1, r4, r1
    ldr	r1, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #5
    bl	LoadDataInWordChuncks
    ldr	r0, =PLTT + 0x120
    ldr	r1, =room_frame_palette_table
    add	r4, r4, r1
    ldr	r1, [r4, #0]
    movs	r2, #32
    bl	LoadDataInWordChuncks
    add	r6, r5, #0
    ldr	r1, =bg_duel_hud_map_0
    ldr	r0, =bg_duel_hud_map_1
    mov	ip, r0
    ldr	r2, =ui_duel_small_digits
    mov	r8, r2
    ldr	r7, =0x000003FF
    movs	r5, #19
.L_loop_2:
    add	r3, r6, #0
    movs	r4, #29
.L_loop:
    ldrh	r2, [r1, #0]
    add	r0, r7, #0
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    add	r0, r2, #1
    strh	r0, [r3, #0]
.L_skip:
    add	r1, #2
    add	r3, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop
    add	r6, #64
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop_2
    ldr	r6, =VRAM + 0x1800
    mov	r1, ip
    movs	r5, #0
    ldr	r0, =0x000003FF
    mov	ip, r0
.L_loop_4:
    add	r7, r6, #0
    add	r7, #64
    add	r3, r5, #1
    add	r5, r6, #0
    movs	r4, #29
.L_loop_3:
    ldrh	r2, [r1, #0]
    mov	r0, ip
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_2
    strh	r2, [r5, #0]
.L_skip_2:
    add	r1, #2
    add	r5, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_3
    add	r6, r7, #0
    add	r5, r3, #0
    cmp	r5, #19
    ble	.L_loop_4
    ldr	r0, =OBJ_VRAM + 0x240
    mov	r1, r8
    movs	r2, #10
    movs	r3, #1
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x380
    ldr	r5, =ui_duel_counters
    add	r1, r5, #0
    movs	r2, #4
    movs	r3, #10
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x2180
    movs	r2, #160
    lsl	r2, r2, #3
    add	r1, r5, r2
    movs	r2, #4
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x2200
    movs	r2, #192
    lsl	r2, r2, #3
    add	r1, r5, r2
    movs	r2, #4
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x2280
    movs	r2, #224
    lsl	r2, r2, #3
    add	r1, r5, r2
    movs	r2, #4
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x640
    movs	r2, #128
    lsl	r2, r2, #4
    add	r1, r5, r2
    movs	r2, #4
    str	r2, [sp, #0]
    movs	r2, #1
    movs	r3, #2
    bl	CopyTilesToObjColumns
    ldr	r0, =OBJ_VRAM + 0x1700
    ldr	r4, =ui_duel_counter_boxes
    add	r1, r4, #0
    movs	r2, #4
    movs	r3, #4
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x2760
    movs	r1, #128
    lsl	r1, r1, #2
    add	r4, r4, r1
    add	r1, r4, #0
    movs	r2, #1
    movs	r3, #1
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x2700
    movs	r2, #130
    lsl	r2, r2, #4
    add	r1, r5, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x2720
    movs	r1, #138
    lsl	r1, r1, #4
    add	r5, r5, r1
    add	r1, r5, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    bl	LoadFieldLayout
    ldr	r5, =DuelFieldState
    movs	r0, #1
    ldrb	r2, [r5, #0]
    orr	r0, r2
    strb	r0, [r5, #0]
    movs	r2, #192
    lsl	r2, r2, #5
    ldrh	r0, [r5, #4]
    and	r2, r0
    strh	r2, [r5, #4]
    ldr	r1, =DuelState
    movs	r0, #1
    ldrb	r1, [r1, #24]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #4
    orr	r2, r0
    strh	r2, [r5, #4]
    ldrb	r0, [r5, #20]
    bl	DrawCursorCardInfo
    ldrb	r0, [r5, #20]
    movs	r1, #1
    bl	F_0800BB70
.L_skip_3:
    ldr	r4, =Duelist
    ldr	r1, [r4, #0]
    movs	r0, #0
    bl	DrawLifePoints
    ldr	r1, =DUELIST_SIZE
    add	r4, r4, r1
    ldr	r1, [r4, #0]
    movs	r0, #1
    bl	DrawLifePoints
    ldr	r0, [r5, #0]
    ldr	r1, =~DuelFieldState_step_MASK
    and	r0, r1
    str	r0, [r5, #0]
    movs	r0, #1
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
