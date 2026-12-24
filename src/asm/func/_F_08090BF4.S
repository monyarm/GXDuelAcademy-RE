.file "_F_08090BF4.S"
.thumb
F_08090BF4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    mov	r9, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    mov	sl, r1
    ldr	r3, =Duelist
    movs	r6, #127
    and	r6, r1
    lsl	r1, r6, #2
    add	r1, r1, r6
    lsl	r1, r1, #4
    movs	r0, #128
    mov	r2, sl
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    str	r0, [sp, #4]
    mov	r3, r9
    lsl	r0, r3, #12
    movs	r4, #192
    lsl	r4, r4, #19
    add	r0, r0, r4
    lsl	r4, r3, #3
    sub	r5, r4, r3
    lsl	r5, r5, #1
    add	r1, r5, #3
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r1, #160
    movs	r2, #200
    mov	r3, r9
    mul	r3, r2
    ldr	r7, =0x00000252
    add	r3, r3, r7
    movs	r2, #1
    mov	r7, r9
    and	r7, r2
    mov	r8, r7
    lsl	r2, r7, #2
    add	r2, #3
    lsl	r2, r2, #4
    str	r2, [sp, #0]
    mov	r2, sl
    bl	ShowCardOrTokenPicture
    add	r5, #1
    mov	r1, r9
    lsl	r0, r1, #6
    add	r0, #1
    lsl	r0, r0, #5
    add	r5, r5, r0
    lsl	r5, r5, #16
    lsr	r5, r5, #16
    add	r7, #1
    lsl	r1, r7, #4
    add	r4, r9
    lsl	r4, r4, #2
    add	r4, r9
    lsl	r4, r4, #3
    add	r4, #2
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    ldr	r3, =scene_card_info_monster_card_frame
    add	r0, r5, #0
    add	r2, r4, #0
    bl	F_08090A28
    sub	r6, #100
    lsl	r6, r6, #24
    lsr	r6, r6, #24
    cmp	r6, #26
    bhi	.L_skip
    lsl	r0, r7, #5
    movs	r1, #160
    lsl	r1, r1, #19
    add	r0, r0, r1
    ldr	r1, =card_frame_palettes_token
    movs	r2, #32
    bl	LoadDataInWordChuncks
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    lsl	r4, r7, #5
    movs	r0, #160
    lsl	r0, r0, #19
    add	r4, r4, r0
    ldr	r0, [sp, #4]
    bl	F_080DD7C4
    add	r1, r0, #0
    add	r0, r4, #0
    movs	r2, #32
    bl	LoadDataInWordChuncks
.L_skip_2:
    movs	r0, #14
    movs	r1, #2
    bl	InitTextCanvas8bpp
    ldr	r2, =TextState
.ifdef REGION_JP
    @ JP tests the save option bits instead of the cartridge game-code character.
    ldr	r0, =SaveData
    movs	r1, #7
    ldrb	r0, [r0, #0]
    and	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
.else
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    movs	r0, #74
    eor	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    sub	r0, #76
.endif
    ldrb	r3, [r2, #8]
    and	r0, r3
    orr	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r3, =font_desc_glyphs
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, [r1, #0]
    str	r0, [r2, #4]
    mov	r0, sl
    bl	F_08002B14
    movs	r0, #127
    mov	r4, sl
    and	r0, r4
    sub	r0, #100
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #26
    bhi	.L_skip_3
    mov	r7, r9
    lsl	r4, r7, #3
    add	r0, r4, r7
    lsl	r0, r0, #2
    add	r0, r9
    lsl	r0, r0, #8
    ldr	r1, =VRAM + 0x43C0
    add	r0, r0, r1
    ldr	r1, =0x00000808
    bl	DrawTextMaskOnTiles
    add	r6, r4, #0
    b	.L_skip_4
    .ltorg
.L_skip_3:
    mov	r3, r9
    lsl	r2, r3, #3
    add	r0, r2, r3
    lsl	r0, r0, #2
    add	r0, r9
    lsl	r0, r0, #8
    ldr	r4, =VRAM + 0x43C0
    add	r3, r0, r4
    ldr	r1, =card_stats
    ldr	r7, [sp, #4]
    lsl	r0, r7, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    ldr	r1, =0x00000707
    add	r6, r2, #0
    cmp	r0, #20
    bhi	.L_skip_5
    ldr	r1, =0x00000808
.L_skip_5:
    add	r0, r3, #0
    bl	DrawTextMaskOnTiles
.L_skip_4:
    ldr	r7, =Duelist
    movs	r0, #127
    mov	r1, sl
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    mov	r2, sl
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r7
    str	r1, [sp, #8]
    add	r0, r1, #0
    add	r0, #48
    ldrb	r4, [r0, #0]
    lsl	r0, r4, #27
    lsr	r0, r0, #27
    cmp	r0, #22
    bgt	.L_skip_6
    cmp	r0, #1
    blt	.L_skip_6
    ldr	r0, =0x00060056
    add	r6, r9
    lsl	r6, r6, #2
    add	r6, r9
    lsl	r6, r6, #3
    add	r6, #2
    lsl	r6, r6, #16
    lsr	r6, r6, #16
    ldr	r3, =0x040E0000
    mov	r8, r3
    add	r1, r6, #0
    orr	r1, r3
    movs	r2, #1
    mov	r3, r9
    and	r2, r3
    add	r2, #11
    lsl	r2, r2, #4
    lsl	r4, r4, #24
    lsr	r3, r4, #29
    sub	r3, #1
    lsl	r3, r3, #7
    ldr	r5, =icon_attribute_small_light
    add	r3, r3, r5
    lsr	r4, r4, #29
    sub	r4, #1
    lsl	r4, r4, #5
    ldr	r5, =icon_attribute_small_light_pal
    add	r4, r4, r5
    str	r4, [sp, #0]
    bl	DrawIconOn8bpp
    mov	r9, r7
    movs	r4, #0
    mov	r7, r8
    ldr	r0, [sp, #8]
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #28
    movs	r5, #0
    cmp	r1, #0
    beq	.L_skip_6
.L_loop:
    lsr	r0, r1, #28
    cmp	r0, #9
    bhi	.L_skip_7
    lsl	r1, r5, #3
    movs	r0, #92
    sub	r0, r0, r1
    movs	r1, #176
    lsl	r1, r1, #13
    orr	r0, r1
    movs	r1, #0
    ldr	r2, =ui_system_debug_font + 0x20
    add	r3, r6, #0
    orr	r3, r7
    bl	DrawTile4bppOn8bpp
    b	.L_skip_8
    .ltorg
.L_skip_7:
    lsr	r1, r1, #28
    add	r0, r4, #0
    bl	__divsi3
    add	r0, #20
    movs	r1, #176
    lsl	r1, r1, #13
    orr	r0, r1
    movs	r1, #0
    ldr	r2, =ui_system_debug_font + 0x20
    add	r3, r6, #0
    orr	r3, r7
.L_skip_9:
    bl	DrawTile4bppOn8bpp
.L_skip_8:
    add	r4, #80
    add	r5, #1
    movs	r0, #127
    mov	r1, sl
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    mov	r2, sl
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r9
    add	r1, #49
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #28
    lsr	r0, r1, #28
    cmp	r5, r0
    blt	.L_loop
.L_skip_6:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
