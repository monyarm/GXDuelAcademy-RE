.file "openBattlePicture.S"
.thumb
OpenBattlePicture:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    lsl	r0, r0, #24
    lsr	r4, r0, #24
    lsl	r1, r1, #24
    lsr	r6, r1, #24
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #7
    bl	FastClearMemory
    bl	BgResetOffsets
    bl	FadeScreenToBlack
    ldr	r0, =SpecialWinScreen
    bl	SetTextCanvas
    ldr	r0, =ScreenWork
    bl	ClearSprites
    movs	r7, #128
    lsl	r7, r7, #19
    movs	r0, #0
    strh	r0, [r7, #0]
    ldr	r0, =SysState
    movs	r1, #186
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r5, #1
    strh	r5, [r0, #0]
    ldr	r1, =REG_BG0CNT
    ldr	r2, =0x00008086
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00008286
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x0000040D
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x0000050F
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r0, #160
    lsl	r0, r0, #19
    ldr	r1, =ui_system_debug_font_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    cmp	r4, #255
    beq	.L_skip
    movs	r0, #0
    add	r1, r4, #0
    bl	F_08090BF4
.L_skip:
    cmp	r6, #255
    beq	.L_skip_2
    movs	r0, #1
    add	r1, r6, #0
    bl	F_08090BF4
.L_skip_2:
    ldr	r0, =VRAM + 0xC000
    movs	r1, #64
    bl	FastClearMemory
    ldr	r0, =PLTT + 0x1A0
    ldr	r1, =bg_menu_c_pal_0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0xC040
    ldr	r1, =bg_menu_c
    movs	r2, #145
    lsl	r2, r2, #5
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0x2000
    ldr	r1, =bg_menu_c_map_0
    ldr	r4, =0x0000141E
    str	r5, [sp, #0]
    add	r2, r4, #0
    movs	r3, #0
    bl	CopyScreenMap
    ldr	r0, =VRAM + 0x2800
    ldr	r1, =bg_menu_c_map_1
    str	r5, [sp, #0]
    add	r2, r4, #0
    movs	r3, #0
    bl	CopyScreenMap
    ldr	r0, =OBJ_PLTT + 0x20
    ldr	r4, =ui_duel_number_glyphs_pal_spell
    add	r1, r4, #0
    movs	r2, #64
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_PLTT + 0x60
    sub	r4, #128
    add	r1, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x400
    ldr	r1, =ui_duel_lp_digits
    movs	r2, #26
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x4400
    ldr	r1, =fx_burst_ring
    movs	r2, #16
    movs	r3, #15
    bl	LoadTiles2D
    ldr	r4, =DuelFieldState + 0x4C
    ldr	r6, =fx_burst_ring_layout
    ldr	r0, =0x02200003
    mov	r8, r0
    add	r0, r4, #0
    add	r1, r6, #0
    mov	r2, r8
    movs	r3, #1
    bl	ObjAnimeInit
    add	r5, r4, #0
    sub	r5, #20
    add	r0, r5, #0
    add	r1, r6, #0
    mov	r2, r8
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r0, #1
    ldrb	r1, [r4, #19]
    orr	r1, r0
    strb	r1, [r4, #19]
    ldrb	r1, [r5, #19]
    orr	r0, r1
    strb	r0, [r5, #19]
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r0, r1, #30
    add	r0, #1
    strb	r0, [r4, #14]
    lsr	r1, r1, #30
    add	r1, #1
    strb	r1, [r5, #14]
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    add	r0, r5, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
.L_loop:
    ldr	r1, =REG_BG0VOFS
    ldr	r2, =0x0000FF40
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #192
    strh	r0, [r1, #0]
    sub	r1, #6
    movs	r0, #4
    strh	r0, [r1, #0]
    add	r1, #4
    add	r2, #188
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldrh	r0, [r7, #0]
    movs	r2, #248
    lsl	r2, r2, #5
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r7, #0]
    sub	r4, #76
    ldr	r0, =0xFFFFFE01
    ldrh	r1, [r4, #2]
    and	r0, r1
    strh	r0, [r4, #2]
    movs	r0, #0
    strh	r0, [r4, #10]
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
