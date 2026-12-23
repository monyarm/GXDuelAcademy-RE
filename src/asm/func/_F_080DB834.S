.file "_F_080DB834.S"
.thumb
F_080DB834:
    push	{r4, r5, r6, lr}
    mov	r6, r8
    push	{r6}
    sub	sp, #4
    ldr	r0, =SpecialWinScreen
    bl	SetTextCanvas
    ldr	r0, =ScreenWork
    bl	ClearSprites
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r4, #128
    lsl	r4, r4, #3
    add	r1, r4, #0
    bl	FastClearMemory
    ldr	r0, =VRAM + 0x8000
    add	r1, r4, #0
    bl	FastClearMemory
    ldr	r0, =VRAM + 0xE800
    movs	r1, #192
    lsl	r1, r1, #5
    bl	FastClearMemory
    ldr	r6, =SysState
    movs	r1, #242
    lsl	r1, r1, #1
    add	r0, r6, r1
    movs	r4, #0
    str	r4, [r0, #0]
    bl	BgResetOffsets
    bl	FadeScreenToBlack
    movs	r5, #128
    lsl	r5, r5, #19
    strh	r4, [r5, #0]
    movs	r2, #186
    lsl	r2, r2, #1
    add	r1, r6, r2
    movs	r0, #1
    strh	r0, [r1, #0]
    ldr	r1, =REG_BG0CNT
    ldr	r2, =0x00001F08
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #4
    ldr	r2, =0x00001D01
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00001E02
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r0, #160
    lsl	r0, r0, #19
    ldr	r1, =ui_system_debug_font_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    movs	r1, #144
    lsl	r1, r1, #4
    add	r0, r1, #0
    strh	r0, [r5, #0]
    ldr	r6, =UnkRam_02019E71
    add	r0, r6, #0
    bl	F_080DB78C
    ldr	r0, =scene_card_rotation_hero_signal
    ldr	r3, [r0, #0]
    movs	r0, #240
    lsl	r0, r0, #5
    str	r0, [sp, #0]
    movs	r0, #71
    movs	r1, #16
    movs	r2, #1
    bl	F_080DA438
    ldr	r0, =OBJ_PLTT
    ldr	r1, =sprites_winged_kuriboh_pal
    movs	r2, #64
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x400
    ldr	r4, =sprites_winged_kuriboh
    add	r1, r4, #0
    movs	r2, #16
    movs	r3, #16
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x600
    movs	r2, #128
    lsl	r2, r2, #6
    add	r4, r4, r2
    add	r1, r4, #0
    movs	r2, #16
    movs	r3, #16
    bl	LoadTiles2D
    add	r4, r6, #0
    add	r4, #71
    ldr	r0, =sprites_winged_kuriboh_layout
    mov	r8, r0
    movs	r2, #128
    lsl	r2, r2, #14
    add	r0, r4, #0
    mov	r1, r8
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r5, #1
    ldrb	r0, [r4, #19]
.L_loop:
    orr	r0, r5
    strb	r0, [r4, #19]
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    add	r6, #91
    ldr	r2, =0x00200001
    add	r0, r6, #0
    mov	r1, r8
    movs	r3, #1
    bl	ObjAnimeInit
    ldrb	r1, [r6, #19]
    orr	r5, r1
    strb	r5, [r6, #19]
    add	r0, r6, #0
    movs	r1, #4
    movs	r2, #1
    bl	ObjAnimeSetAnim
    movs	r0, #19
    bl	PlayMusic
    movs	r0, #1
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
