.file "drawCardDetailName.S"
.thumb
DrawCardDetailName:
.ifdef REGION_JP
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    movs	r0, #0
    mov	sl, r0
    movs	r7, #2
    movs	r1, #1
    mov	r9, r1
    movs	r3, #0
    str	r3, [sp, #0]
    ldr	r2, =CardDetailScreen
    ldrb	r1, [r2, #0]
    and	r7, r1
    cmp	r7, #0
    beq	.L_jp
    mov	r0, r9
    and	r0, r1
    cmp	r0, #0
    beq	.L_jp_2
    ldr	r0, [r2, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #18
    bl	GetTokenNameKana
    add	r6, r0, #0
    b	.L_jp_3
    .ltorg
.L_jp_2:
    ldr	r0, [r2, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #18
    bl	GetTokenName
    add	r6, r0, #0
    b	.L_jp_3
.L_jp:
    mov	r0, r9
    and	r0, r1
    cmp	r0, #0
    beq	.L_jp_4
    ldr	r1, =card_name_offsets_jp
    ldr	r0, [r2, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #18
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_jp_5
    .ltorg
.L_jp_4:
    ldr	r1, =card_name_offsets
    ldr	r0, [r2, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #18
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_jp_5:
    add	r6, r1, r0
.L_jp_3:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_jp_6
    add	r4, r6, #0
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
    movs	r3, #0
    mov	sl, r3
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_jp_7
.L_jp_8:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #8
    ldrb	r3, [r4, #1]
    orr	r0, r3
    bl	GetSjisGlyphWidth
    add	sl, r0
    add	r4, #2
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_jp_8
    b	.L_jp_7
    .ltorg
.L_jp_6:
    add	r4, r6, #0
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_jp_7
    ldr	r5, =TextState
    ldr	r2, =font_desc_glyphs
    movs	r0, #3
    neg	r0, r0
    add	r7, r0, #0
.L_jp_9:
    ldrb	r1, [r4, #0]
    ldr	r0, =toupper_table
    add	r0, r1, r0
    ldrb	r0, [r0, #0]
    ldrb	r0, [r5, #8]
    and	r0, r7
    strb	r0, [r5, #8]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    str	r0, [r5, #4]
    str	r2, [sp, #4]
    bl	GetCharacterWidth
    mov	r1, sl
    add	r1, #1
    add	r1, r1, r0
    mov	sl, r1
    add	r4, #1
    ldrb	r0, [r4, #0]
    ldr	r2, [sp, #4]
    cmp	r0, #0
    bne	.L_jp_9
.L_jp_7:
    ldr	r0, =CardDetailScreen
    mov	r1, sl
    str	r1, [r0, #20]
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_jp_10
    ldr	r2, =TextState
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r2, #8]
    and	r0, r3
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
    mov	r0, sl
    cmp	r0, #223
    bgt	.L_jp_11
    lsr	r0, r0, #31
    add	r0, sl
    asr	r0, r0, #1
    movs	r1, #120
    sub	r7, r1, r0
    movs	r0, #32
    movs	r1, #2
    bl	InitTextCanvas
    b	.L_jp_12
    .ltorg
.L_jp_11:
    movs	r7, #2
    movs	r0, #64
    movs	r1, #2
    bl	InitTextCanvas
    movs	r1, #1
    str	r1, [sp, #0]
.L_jp_12:
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    bne	.L_jp_13
    b	.L_jp_14
.L_jp_13:
    ldrb	r3, [r6, #0]
    lsl	r4, r3, #8
    ldrb	r0, [r6, #1]
    orr	r4, r0
    add	r0, r4, #0
    bl	GetSjisGlyphWidth
    add	r5, r0, #0
    add	r0, r4, #0
    add	r1, r7, #0
    mov	r2, r9
    ldr	r3, =TEXT_OUTLINE | TEXT_DARK_GRAY
    bl	DrawSjisGlyph
    add	r0, r4, #0
    add	r1, r7, #0
    mov	r2, r9
    movs	r3, #7
    bl	DrawSjisGlyph
    add	r7, r7, r5
    add	r6, #2
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    bne	.L_jp_13
    b	.L_jp_14
    .ltorg
.L_jp_10:
    mov	r8, r6
    ldr	r2, =TextState
    movs	r1, #2
    ldrb	r3, [r2, #8]
    orr	r1, r3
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
    mov	r0, sl
    cmp	r0, #223
    bgt	.L_jp_15
    lsr	r0, r0, #31
    add	r0, sl
    asr	r0, r0, #1
    movs	r1, #120
    sub	r7, r1, r0
    movs	r0, #32
    movs	r1, #2
    bl	InitTextCanvas
    b	.L_jp_16
    .ltorg
.L_jp_15:
    movs	r7, #2
    movs	r0, #64
    movs	r1, #2
    bl	InitTextCanvas
    movs	r1, #1
    str	r1, [sp, #0]
.L_jp_16:
    mov	r3, r8
    ldrb	r0, [r3, #0]
    cmp	r0, #0
    beq	.L_jp_14
    ldr	r6, =TextState
    ldr	r0, =font_desc_glyphs
    mov	sl, r0
.L_jp_19:
    mov	r1, r8
    ldrb	r5, [r1, #0]
    ldr	r0, =toupper_table
    add	r0, r5, r0
    ldrb	r3, [r0, #0]
    cmp	r3, r5
    beq	.L_jp_17
    ldrb	r5, [r0, #0]
    movs	r1, #3
    neg	r1, r1
    add	r0, r1, #0
    ldrb	r3, [r6, #8]
    and	r0, r3
    strb	r0, [r6, #8]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r0, sl
    ldr	r0, [r0, #0]
    str	r0, [r6, #4]
    movs	r0, #3
    mov	r9, r0
    b	.L_jp_18
    .ltorg
.L_jp_17:
    movs	r0, #2
    ldrb	r1, [r6, #8]
    orr	r0, r1
    strb	r0, [r6, #8]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, sl
    ldr	r0, [r1, #0]
    str	r0, [r6, #4]
    movs	r3, #2
    mov	r9, r3
.L_jp_18:
    bl	GetCharacterWidth
    add	r4, r0, #0
    add	r4, #1
    add	r0, r5, #0
    add	r1, r7, #0
    mov	r2, r9
    ldr	r3, =TEXT_OUTLINE | TEXT_DARK_GRAY
    bl	DrawAsciiGlyph
    add	r0, r5, #0
    add	r1, r7, #0
    mov	r2, r9
    movs	r3, #7
    bl	DrawAsciiGlyph
    add	r7, r7, r4
    movs	r0, #1
    add	r8, r0
    mov	r1, r8
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_jp_19
.L_jp_14:
    ldr	r0, =0x06007040
    movs	r1, #15
    bl	CopyTextToBg
    ldr	r3, [sp, #0]
    cmp	r3, #0
    beq	.L_jp_20
    movs	r4, #193
    lsl	r4, r4, #1
    movs	r1, #0
    ldr	r6, =CardDetailScreen
.L_jp_23:
    add	r0, r1, #0
    add	r0, #18
    lsl	r0, r0, #16
    lsr	r0, r0, #10
    ldr	r3, =0x06000800
    add	r2, r0, r3
    add	r5, r1, #1
    movs	r3, #31
.L_jp_21:
    add	r1, r4, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    strh	r1, [r2, #0]
    add	r2, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_jp_21
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    movs	r3, #31
.L_jp_22:
    add	r1, r4, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    strh	r1, [r2, #0]
    add	r2, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_jp_22
    add	r1, r5, #0
    cmp	r1, #1
    ble	.L_jp_23
    b	.L_jp_24
    .ltorg
.L_jp_20:
    ldr	r1, =0x06000C80
    movs	r3, #0
    ldr	r6, =CardDetailScreen
    movs	r0, #193
    lsl	r0, r0, #1
    add	r2, r0, #0
.L_jp_25:
    add	r0, r3, r2
    strh	r0, [r1, #0]
    add	r1, #2
    add	r3, #1
    cmp	r3, #127
    ble	.L_jp_25
.L_jp_24:
    movs	r1, #0
    str	r1, [r6, #24]
    ldr	r0, =REG_BG1HOFS
    strh	r1, [r0, #0]
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
.else
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    movs	r0, #0
    mov	r8, r0
    movs	r7, #2
    movs	r1, #1
    mov	sl, r1
    movs	r2, #0
    str	r2, [sp, #0]
    ldr	r2, =CardDetailScreen
    ldrb	r1, [r2, #0]
    and	r7, r1
    cmp	r7, #0
    beq	.L_skip
    mov	r0, sl
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, [r2, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #18
    bl	GetTokenNameKana
    add	r5, r0, #0
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r0, [r2, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #18
    bl	GetTokenName
    add	r5, r0, #0
    b	.L_skip_3
.L_skip:
    mov	r0, sl
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, =card_name_offsets_jp
    ldr	r0, [r2, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #18
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_5
    .ltorg
.L_skip_4:
    ldr	r1, =card_name_offsets - 0x4
    ldr	r0, [r2, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #18
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_5:
    add	r5, r1, r0
.L_skip_3:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_6
    add	r4, r5, #0
    ldr	r2, =TextState
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r2, #8]
    and	r0, r3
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
    movs	r0, #0
    mov	r8, r0
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    beq	.L_skip_7
.L_loop:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #8
    ldrb	r2, [r4, #1]
    orr	r0, r2
    bl	GetSjisGlyphWidth
    add	r8, r0
    add	r4, #2
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_loop
    b	.L_skip_7
    .ltorg
.L_skip_6:
    add	r4, r5, #0
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r7, =TextState
    ldr	r6, =font_desc_glyphs
    movs	r3, #3
    neg	r3, r3
    mov	r9, r3
.L_loop_2:
    ldrb	r2, [r4, #0]
    movs	r0, #0
    ldrsb	r0, [r4, r0]
    cmp	r0, #0
    bge	.L_skip_8
    lsl	r0, r2, #8
    ldrb	r1, [r4, #1]
    orr	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r2, #2
    neg	r2, r2
    add	r1, r2, #0
    ldrb	r3, [r7, #8]
    and	r1, r3
    movs	r2, #2
    orr	r1, r2
    strb	r1, [r7, #8]
    lsl	r1, r1, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    add	r1, r1, r6
    ldr	r1, [r1, #0]
    str	r1, [r7, #4]
    bl	GetSjisGlyphWidth
    add	r8, r0
    add	r4, #2
    b	.L_skip_9
    .ltorg
.L_skip_8:
    ldr	r3, =TextState
    movs	r0, #1
    ldrb	r1, [r3, #8]
    orr	r1, r0
    strb	r1, [r3, #8]
    ldr	r0, =toupper_table
    add	r0, r2, r0
    ldrb	r0, [r0, #0]
    mov	r0, r9
    and	r0, r1
    strb	r0, [r3, #8]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r0, r0, r6
    ldr	r0, [r0, #0]
    str	r0, [r3, #4]
    bl	GetCharacterWidth
    mov	r1, r8
    add	r1, #1
    add	r1, r1, r0
    mov	r8, r1
    add	r4, #1
.L_skip_9:
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_loop_2
.L_skip_7:
    ldr	r0, =CardDetailScreen
    mov	r1, r8
    str	r1, [r0, #20]
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_10
    add	r6, r5, #0
    movs	r0, #2
    neg	r0, r0
    ldr	r2, =TextState
    ldrb	r2, [r2, #8]
    and	r0, r2
    movs	r1, #2
    orr	r0, r1
    ldr	r3, =TextState
    strb	r0, [r3, #8]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    ldr	r1, =font_desc_glyphs
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    str	r0, [r3, #4]
    mov	r2, r8
    cmp	r2, #223
    bgt	.L_skip_11
    lsr	r0, r2, #31
    add	r0, r8
    asr	r0, r0, #1
    movs	r1, #120
    sub	r7, r1, r0
    movs	r0, #32
    movs	r1, #2
    bl	InitTextCanvas
    b	.L_skip_12
    .ltorg
.L_skip_11:
    movs	r7, #2
    movs	r0, #64
    movs	r1, #2
    bl	InitTextCanvas
    movs	r3, #1
    str	r3, [sp, #0]
.L_skip_12:
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    bne	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    ldrb	r0, [r6, #0]
    lsl	r4, r0, #8
    ldrb	r1, [r6, #1]
    orr	r4, r1
    add	r0, r4, #0
    bl	GetSjisGlyphWidth
    add	r5, r0, #0
    add	r0, r4, #0
    add	r1, r7, #0
    mov	r2, sl
    ldr	r3, =TEXT_OUTLINE | TEXT_DARK_GRAY
    bl	DrawSjisGlyph
    add	r0, r4, #0
    add	r1, r7, #0
    mov	r2, sl
    movs	r3, #7
    bl	DrawSjisGlyph
    add	r7, r7, r5
    add	r6, #2
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    bne	.L_skip_13
    b	.L_skip_14
    .ltorg
.L_skip_10:
    add	r6, r5, #0
    movs	r0, #2
    ldr	r2, =TextState
    ldrb	r2, [r2, #8]
    orr	r0, r2
    ldr	r3, =TextState
    strb	r0, [r3, #8]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    ldr	r0, =font_desc_glyphs
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    str	r0, [r3, #4]
    mov	r1, r8
    cmp	r1, #223
    bgt	.L_skip_15
    lsr	r0, r1, #31
    add	r0, r8
    asr	r0, r0, #1
    movs	r1, #120
    sub	r7, r1, r0
    movs	r0, #32
    movs	r1, #2
    bl	InitTextCanvas
    b	.L_skip_16
    .ltorg
.L_skip_15:
    movs	r7, #2
    movs	r0, #64
    movs	r1, #2
    bl	InitTextCanvas
    movs	r2, #1
    str	r2, [sp, #0]
.L_skip_16:
    movs	r3, #1
    mov	sl, r3
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_skip_14
    ldr	r0, =TextState
    mov	r9, r0
    ldr	r1, =font_desc_glyphs
    mov	r8, r1
.L_loop_3:
    ldrb	r5, [r6, #0]
    movs	r0, #0
    ldrsb	r0, [r6, r0]
    cmp	r0, #0
    bge	.L_skip_17
    lsl	r4, r5, #8
    ldrb	r2, [r6, #1]
    orr	r4, r2
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    add	r0, r4, #0
    bl	GetSjisGlyphWidth
    add	r5, r0, #0
    movs	r3, #2
    neg	r3, r3
    add	r0, r3, #0
    mov	r1, r9
    ldrb	r1, [r1, #8]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    mov	r2, r9
    strb	r0, [r2, #8]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    add	r0, r8
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    add	r0, r4, #0
    add	r1, r7, #0
    mov	r2, sl
    ldr	r3, =TEXT_OUTLINE | TEXT_DARK_GRAY
    bl	DrawSjisGlyph
    add	r0, r4, #0
    add	r1, r7, #0
    mov	r2, sl
    movs	r3, #7
    bl	DrawSjisGlyph
    add	r7, r7, r5
    add	r6, #2
    b	.L_skip_18
    .ltorg
.L_skip_17:
    ldr	r2, =TextState
    movs	r0, #1
    ldrb	r1, [r2, #8]
    orr	r1, r0
    strb	r1, [r2, #8]
    ldr	r0, =toupper_table
    add	r0, r5, r0
    ldrb	r3, [r0, #0]
    cmp	r3, r5
    beq	.L_skip_19
    ldrb	r5, [r0, #0]
    movs	r3, #3
    neg	r3, r3
    add	r0, r3, #0
    and	r0, r1
    strb	r0, [r2, #8]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r0, r8
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    movs	r0, #3
    mov	sl, r0
    b	.L_skip_20
    .ltorg
.L_skip_19:
    movs	r0, #2
    orr	r0, r1
    strb	r0, [r2, #8]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, r8
    ldr	r0, [r1, #0]
    str	r0, [r2, #4]
    movs	r1, #2
    mov	sl, r1
.L_skip_20:
    bl	GetCharacterWidth
    add	r4, r0, #0
    add	r4, #1
    add	r0, r5, #0
    add	r1, r7, #0
    mov	r2, sl
    ldr	r3, =TEXT_OUTLINE | TEXT_DARK_GRAY
    bl	DrawAsciiGlyph
    add	r0, r5, #0
    add	r1, r7, #0
    mov	r2, sl
    movs	r3, #7
    bl	DrawAsciiGlyph
    add	r7, r7, r4
    add	r6, #1
.L_skip_18:
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    bne	.L_loop_3
.L_skip_14:
    ldr	r0, =VRAM + 0x7040
    movs	r1, #15
    bl	CopyTextToBg
    ldr	r2, [sp, #0]
    cmp	r2, #0
    beq	.L_skip_21
    movs	r4, #193
    lsl	r4, r4, #1
    movs	r1, #0
    ldr	r6, =CardDetailScreen
.L_loop_6:
    add	r0, r1, #0
    add	r0, #18
    lsl	r0, r0, #16
    lsr	r0, r0, #10
    ldr	r3, =VRAM + 0x800
    add	r2, r0, r3
    add	r5, r1, #1
    movs	r3, #31
.L_loop_4:
    add	r1, r4, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    strh	r1, [r2, #0]
    add	r2, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop_4
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    movs	r3, #31
.L_loop_5:
    add	r1, r4, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    strh	r1, [r2, #0]
    add	r2, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop_5
    add	r1, r5, #0
    cmp	r1, #1
    ble	.L_loop_6
    b	.L_skip_22
    .ltorg
.L_skip_21:
    ldr	r1, =VRAM + 0xC80
    movs	r3, #0
    ldr	r6, =CardDetailScreen
    movs	r0, #193
    lsl	r0, r0, #1
    add	r2, r0, #0
.L_loop_7:
    add	r0, r3, r2
    strh	r0, [r1, #0]
    add	r1, #2
    add	r3, #1
    cmp	r3, #127
    ble	.L_loop_7
.L_skip_22:
    movs	r1, #0
    str	r1, [r6, #24]
    ldr	r0, =REG_BG1HOFS
    strh	r1, [r0, #0]
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
.endif
