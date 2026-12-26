.file "loadShopScreen.S"
.thumb
LoadShopScreen:
    push	{r4, r5, r6, r7, lr}
    ldr	r4, =0xFFFFF7F8
    add	sp, r4
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    bl	FadeScreenToBlack
    bl	BgResetOffsets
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
    bl	LoadDebugFont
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
    movs	r0, #3
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r2, #131
    lsl	r2, r2, #1
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r3, =0x00000209
    add	r0, r3, #0
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r4, #194
    lsl	r4, r4, #2
    add	r0, r4, #0
    strh	r0, [r1, #0]
    ldr	r0, =location_bg_tiles_table
    ldr	r1, [r0, #24]
    ldr	r0, =location_bg_map_table
    ldr	r4, [r0, #24]
    ldr	r0, =location_bg_palette_table
    ldr	r6, [r0, #24]
    ldr	r0, =VRAM + 0x2000
    ldr	r2, [r1, #0]
    add	r1, r2, #4
    ldr	r2, [r2, #0]
    bl	LoadDataInWordChuncks
    ldr	r0, [r4, #0]
    add	r1, r0, #4
    ldr	r2, [r0, #0]
    add	r0, sp, #8
    bl	LoadDataInWordChuncks
    ldr	r0, =0x000020FF
    add	r3, r0, #0
    add	r2, sp, #8
    movs	r1, #160
    lsl	r1, r1, #2
.L_loop:
    ldrh	r4, [r2, #0]
    add	r0, r3, r4
    strh	r0, [r5, #0]
    add	r5, #2
    add	r2, #2
    sub	r1, #1
    cmp	r1, #0
    bne	.L_loop
    ldr	r0, =PLTT + 0x40
    ldr	r1, [r6, #0]
    movs	r2, #128
    lsl	r2, r2, #1
    bl	CopyData
    ldr	r5, =VRAM + 0x800
    movs	r1, #174
    lsl	r1, r1, #1
    add	r0, r1, #0
    movs	r1, #128
    lsl	r1, r1, #3
.L_loop_2:
    strh	r0, [r5, #0]
    add	r5, #2
    sub	r1, #1
    cmp	r1, #0
    bne	.L_loop_2
    ldr	r0, =ShopState
    add	r0, #216
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    bl	LoadShopkeeper
    ldr	r5, =VRAM + 0x1000
    movs	r0, #186
    movs	r1, #128
    lsl	r1, r1, #3
.L_loop_3:
    strh	r0, [r5, #0]
    add	r5, #2
    sub	r1, #1
    cmp	r1, #0
    bne	.L_loop_3
    ldr	r0, =VRAM + 0x9540
    ldr	r1, =ui_bg_tiles_yellow_grid
    movs	r2, #192
    bl	LoadDataInWordChuncks
    ldr	r0, =PLTT + 0x20
    ldr	r1, =scene_text_background + 0x8
    movs	r2, #32
    bl	LoadDataInWordChuncks
    movs	r0, #19
    movs	r1, #11
    bl	DrawShopLabelBox
    ldr	r5, =VRAM + 0x1800
    movs	r0, #186
    movs	r1, #128
    lsl	r1, r1, #3
.L_loop_4:
    strh	r0, [r5, #0]
    add	r5, #2
    sub	r1, #1
    cmp	r1, #0
    bne	.L_loop_4
    ldr	r0, =UnkRam_0203CE50
    ldr	r1, =PasswordTextCanvas
    movs	r3, #146
    lsl	r3, r3, #1
    movs	r2, #228
    str	r2, [sp, #0]
    movs	r2, #0
    str	r2, [sp, #4]
    movs	r2, #3
    bl	InitDialogue
    bl	LoadShopPackSprites
    cmp	r7, #1
    beq	.L_skip
    cmp	r7, #2
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    ldr	r0, =REG_BG1HOFS
    movs	r2, #240
    strh	r2, [r0, #0]
    ldr	r1, =REG_WINOUT
    movs	r0, #63
    strh	r0, [r1, #0]
    sub	r1, #2
    movs	r0, #61
    strh	r0, [r1, #0]
    sub	r1, #4
    movs	r0, #160
    strh	r0, [r1, #0]
    ldr	r0, =REG_WIN0H
    strh	r2, [r0, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #6
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    bl	LoadShownPacks
.L_skip_3:
    movs	r0, #128
    lsl	r0, r0, #19
    ldrh	r1, [r0, #0]
    movs	r4, #216
    lsl	r4, r4, #5
    add	r2, r4, #0
    orr	r1, r2
    strh	r1, [r0, #0]
    ldr	r3, =0x00000808
    add	sp, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
