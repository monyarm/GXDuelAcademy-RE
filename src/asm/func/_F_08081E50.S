.file "_F_08081E50.S"
.thumb
F_08081E50:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    ldr	r0, =UnkRam_0202822C
    movs	r1, #4
    bl	FastClearMemory
    ldr	r0, =OBJ_PLTT + 0xE0
    ldr	r1, =ui_system_debug_font_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_PLTT + 0x140
    ldr	r1, =fx_special_win_a_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x2B80
    ldr	r1, =sprites_field_card_icon
.L_loop:
    movs	r2, #4
    movs	r3, #4
    bl	LoadTiles2D
    movs	r0, #30
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r2, =TextState
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r2, #8]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r1, =font_desc_glyphs
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    ldr	r1, =DuelState
    movs	r2, #133
    lsl	r2, r2, #3
    add	r1, r1, r2
    movs	r0, #16
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =OBJ_VRAM + 0x3800
    ldr	r1, =fx_special_win_b
    movs	r2, #4
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r2, =0x00001086
    ldr	r3, =str_chain_resolving
    movs	r0, #2
    movs	r1, #2
    bl	DrawText
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =OBJ_VRAM + 0x3800
    ldr	r1, =fx_special_win_a
    movs	r2, #4
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r2, =0x00001087
    ldr	r3, =str_chain_activating
    movs	r0, #2
    movs	r1, #2
    bl	DrawText
.L_skip_2:
    ldr	r0, =OBJ_VRAM + 0x4000
    movs	r1, #0
    bl	CopyTextToObj
    movs	r2, #0
    ldr	r0, =DuelState
    ldr	r3, =DuelState_unk_424
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #144
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #24
    lsr	r3, r1, #25
    str	r3, [sp, #0]
    add	r0, r3, #0
    cmp	r0, #3
    bls	.L_skip_3
    sub	r2, r0, #3
    movs	r0, #3
    str	r0, [sp, #0]
.L_skip_3:
    movs	r1, #0
    mov	r9, r1
    ldr	r3, [sp, #0]
    cmp	r9, r3
    blt	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    add	r7, r2, #1
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #3
    mov	sl, r0
.L_loop_2:
    ldr	r0, =DuelState
    ldr	r1, =DuelState_unk_424
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	r2, sl
    add	r6, r0, r2
    movs	r3, #4
    mov	r8, r3
    movs	r0, #30
    movs	r1, #4
    movs	r2, #1
    movs	r3, #2
    bl	InitTextCanvasWrap
    movs	r1, #2
    neg	r1, r1
    add	r0, r1, #0
    ldr	r2, =TextState
    ldrb	r2, [r2, #8]
    and	r0, r2
    movs	r3, #3
    neg	r3, r3
    add	r1, r3, #0
    and	r0, r1
    ldr	r1, =TextState
    strb	r0, [r1, #8]
    ldr	r0, =font_desc_glyphs
    ldr	r0, [r0, #0]
    str	r0, [r1, #4]
    movs	r0, #2
    movs	r1, #4
    movs	r2, #7
    ldr	r3, =str_block
    bl	DrawText
    ldr	r0, =str_block
    bl	GetTextWidth
    add	r5, r0, #2
    cmp	r7, #9
    ble	.L_skip_6
    add	r5, #10
.L_skip_6:
    add	r0, r5, #0
    movs	r1, #4
    movs	r2, #7
    add	r3, r7, #0
    bl	F_080E089C
    add	r5, #15
    movs	r0, #1
    ldrb	r2, [r6, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r4, =str_block
    .ifdef REGION_JP
    add	r4, #20
    .else
    add	r4, #12
    .endif
    add	r0, r5, #0
    movs	r1, #4
    movs	r2, #6
    add	r3, r4, #0
    bl	DrawText
    add	r0, r4, #0
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    .hword 0x1C28   @ addvs	r0, r5, #0
    .hword 0x2104   @ movvs	r1, #4
    movs	r2, #6
    ldr	r3, =ui_you
    bl	DrawText
    ldr	r0, =ui_you
.L_skip_8:
    bl	GetTextWidth
    add	r5, r5, r0
    add	r5, #5
    movs	r0, #16
    ldrb	r3, [r6, #2]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r4, =ui_destroy
    add	r0, r5, #0
    mov	r1, r8
    movs	r2, #3
    add	r3, r4, #0
    bl	DrawText
    add	r0, r4, #0
    bl	GetTextWidth
    add	r1, r5, #5
    add	r5, r1, r0
.L_skip_9:
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r4, =ui_negate
    add	r0, r5, #0
    mov	r1, r8
    movs	r2, #3
    add	r3, r4, #0
    bl	DrawText
    add	r0, r4, #0
    bl	GetTextWidth
.L_skip_10:
    movs	r5, #2
    movs	r2, #16
    add	r8, r2
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_11
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    ldrh	r6, [r6, #0]
    lsl	r3, r6, #23
    lsr	r1, r3, #24
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    add	r3, r1, #0
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r2, r2, r0
    ldr	r3, =Duelist
    add	r2, r2, r3
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    ldr	r1, =card_name_offsets_jp
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldrh	r6, [r6, #0]
    lsl	r3, r6, #23
    lsr	r1, r3, #24
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    add	r3, r1, #0
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r2, r2, r0
    ldr	r3, =Duelist
    add	r2, r2, r3
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    ldr	r1, =card_name_offsets_lookup
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_12:
    add	r3, r1, r0
    add	r0, r5, #0
    mov	r1, r8
    movs	r2, #7
    bl	DrawText
    mov	r2, r9
    lsl	r0, r2, #12
    ldr	r3, =OBJ_VRAM + 0x4800
    add	r0, r0, r3
    movs	r1, #0
    bl	CopyTextToObj
    add	r7, #1
    movs	r0, #24
    add	sl, r0
    movs	r1, #1
    add	r9, r1
    ldr	r2, [sp, #0]
    cmp	r9, r2
    bge	.L_skip_5
    b	.L_loop_2
.L_skip_5:
    ldr	r0, =UnkRam_0202822C
    movs	r2, #0
    strb	r2, [r0, #0]
    ldr	r1, =DuelState
    ldr	r3, =0x0000042A
    add	r1, r1, r3
    ldr	r0, =0xFFFFE01F
    ldrh	r3, [r1, #0]
    and	r0, r3
    strh	r0, [r1, #0]
    ldr	r0, =DuelFieldState
    movs	r1, #64
    ldrh	r3, [r0, #4]
    orr	r1, r3
    strh	r1, [r0, #4]
    strh	r2, [r0, #6]
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
