.file "_F_080C9B68.S"
.thumb
F_080C9B68:
    push	{r4, r5, r6, lr}
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6}
    sub	sp, #8
    bl	FadeScreenToBlack
    movs	r5, #192
    lsl	r5, r5, #19
    movs	r1, #128
    lsl	r1, r1, #9
    add	r0, r5, #0
    bl	FastClearMemory
    movs	r0, #224
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #3
    bl	FastClearMemory
    bl	BgResetOffsets
    bl	F_080E27CC
    ldr	r4, =UnkRam_0202B440
    add	r0, r4, #0
    bl	SetTextCanvas
    ldr	r0, =UnkRam_0203B440
    bl	ClearSprites
    movs	r0, #128
    lsl	r0, r0, #19
    mov	r9, r0
    movs	r0, #0
    mov	r1, r9
    strh	r0, [r1, #0]
    ldr	r0, =SysState
    movs	r2, #186
    lsl	r2, r2, #1
    add	r0, r0, r2
    movs	r1, #0
    mov	r8, r1
    movs	r1, #1
    strh	r1, [r0, #0]
    ldr	r1, =REG_BG0CNT
    movs	r0, #7
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00004105
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r2, #195
    lsl	r2, r2, #2
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r0, =UnkRam_0202B2A0
    movs	r1, #2
    str	r1, [sp, #0]
    movs	r1, #5
    str	r1, [sp, #4]
    add	r1, r4, #0
    movs	r2, #3
    movs	r3, #66
    bl	F_080BD394
    movs	r0, #18
    str	r0, [sp, #0]
    ldr	r0, =scene_backgrounds_duel_puzzle
    str	r0, [sp, #4]
    add	r0, r5, #0
    movs	r1, #0
    movs	r2, #0
    movs	r3, #1
    bl	CardPileBackgroundLoad
    ldr	r0, =VRAM + 0x4040
    ldr	r1, =ui_puzzle_numbers
    movs	r2, #128
    lsl	r2, r2, #2
    bl	LoadDataInWordChuncks
    ldr	r0, =PLTT + 0x60
    ldr	r1, =ui_puzzle_numbers_pal_0
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =PLTT + 0x80
    ldr	r1, =ui_puzzle_numbers_pal_1
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =ui_puzzle_puzzle_bars
    movs	r2, #16
    movs	r3, #16
    bl	LoadTiles2D
    ldr	r0, =OBJ_PLTT
    ldr	r1, =ui_puzzle_puzzle_bars_pal_0
    movs	r2, #160
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x4200
    ldr	r1, =ui_puzzle_puzzle_digits
    movs	r2, #16
    movs	r3, #16
    bl	LoadTiles2D
    ldr	r0, =OBJ_PLTT + 0xA0
    ldr	r1, =ui_puzzle_puzzle_digits_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r4, =TimedDuelScreen + 0x10
    ldr	r1, =ui_puzzle_puzzle_bars_layout
    movs	r2, #128
    lsl	r2, r2, #18
    add	r0, r4, #0
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r6, #1
    ldrb	r1, [r4, #19]
    orr	r1, r6
    movs	r5, #127
    add	r0, r5, #0
    ldrb	r2, [r4, #18]
    and	r0, r2
    strb	r0, [r4, #18]
    movs	r0, #32
    orr	r1, r0
    strb	r1, [r4, #19]
    add	r4, #20
    ldr	r1, =ui_puzzle_puzzle_digits_layout
    ldr	r2, =0x02100005
    add	r0, r4, #0
    movs	r3, #1
    bl	ObjAnimeInit
    ldrb	r0, [r4, #19]
    orr	r6, r0
    strb	r6, [r4, #19]
    ldrb	r1, [r4, #18]
    and	r5, r1
    strb	r5, [r4, #18]
    ldr	r0, =PLTT + 0x2
    mov	r2, r8
    strh	r2, [r0, #0]
    ldr	r0, =OBJ_PLTT + 0x1E0
    ldr	r1, =ui_system_debug_font_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_PLTT + 0x1E2
    mov	r1, r8
    strh	r1, [r0, #0]
    bl	DrawTimedDuelTierTitles
    movs	r2, #152
    lsl	r2, r2, #5
    add	r0, r2, #0
    mov	r1, r9
    strh	r0, [r1, #0]
    add	sp, #8
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
