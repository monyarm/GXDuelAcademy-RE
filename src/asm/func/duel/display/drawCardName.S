.file "drawCardName.S"
.thumb
DrawCardName:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    movs	r0, #13
.ifdef REGION_JP
    mov	sl, r0
.else
    mov	r8, r0
.endif
    movs	r1, #1
    mov	r9, r1
    ldr	r3, =TextState
    movs	r1, #2
    ldrb	r0, [r3, #8]
    orr	r1, r0
    strb	r1, [r3, #8]
    ldr	r4, =font_desc_glyphs
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    str	r0, [r3, #4]
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip
    ldr	r0, =CardDetailScreen
    ldrb	r1, [r0, #0]
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    mov	r0, r9
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =card_name_offsets_jp
    lsl	r2, r2, #2
    add	r0, r2, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_3
    .ltorg
.L_skip_2:
.ifdef REGION_JP
    ldr	r0, =card_name_offsets
.else
    ldr	r0, =card_name_offsets - 0x4
.endif
    lsl	r2, r2, #2
    add	r0, r2, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_3:
    add	r4, r1, r0
.ifdef REGION_JP
    mov	r8, r2
.endif
    movs	r7, #1
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    ldr	r0, =card_stats
.ifdef REGION_JP
    add	r8, r0
.else
    add	r2, r2, r0
    mov	sl, r2
.endif
.L_loop:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #8
    ldrb	r1, [r4, #1]
    orr	r0, r1
    add	r5, r0, #0
    bl	GetSjisGlyphWidth
.ifdef REGION_JP
    mov	r1, sl
.else
    mov	r1, r8
.endif
    add	r6, r1, r0
    cmp	r6, #92
    bgt	.L_skip_6
.ifdef REGION_JP
    mov	r0, r8
.else
    mov	r0, sl
.endif
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r1, r0
    lsr	r1, r1, #20
    movs	r3, #7
    cmp	r1, #20
    bhi	.L_skip_7
    movs	r3, #8
.L_skip_7:
    add	r0, r5, #0
.ifdef REGION_JP
    mov	r1, sl
.else
    mov	r1, r8
.endif
    mov	r2, r9
    bl	DrawSjisGlyph
.ifdef REGION_JP
    mov	sl, r6
.else
    mov	r8, r6
.endif
    b	.L_skip_8
    .ltorg
.L_skip_6:
    movs	r7, #0
.L_skip_8:
    add	r4, #2
    ldrb	r0, [r4, #0]
    cmp	r0, #0
.ifdef REGION_JP
    beq	.L_skip_5
.else
    bne	.L_skip_9
    b	.L_skip_5
.endif
.L_skip_9:
    cmp	r7, #0
    bne	.L_loop
    b	.L_skip_5
.L_skip:
.ifdef REGION_JP
    ldr	r0, =card_name_offsets
.else
    ldr	r0, =card_name_offsets - 0x4
.endif
    lsl	r2, r2, #2
    add	r0, r2, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
    add	r6, r1, r0
    movs	r1, #1
    str	r1, [sp, #0]
    ldrb	r0, [r6, #0]
.ifdef REGION_JP
    mov	r8, r2
    cmp	r0, #0
    beq	.L_skip_5
.else
    cmp	r0, #0
    bne	.L_skip_10
    b	.L_skip_5
.L_skip_10:
    ldr	r0, =card_stats
    add	r2, r2, r0
    mov	sl, r2
.endif
    add	r7, r3, #0
.L_loop_2:
    ldrb	r5, [r6, #0]
.ifndef REGION_JP
    movs	r0, #0
    ldrsb	r0, [r6, r0]
    cmp	r0, #0
    bge	.L_skip_11
    lsl	r0, r5, #8
    ldrb	r1, [r6, #1]
    orr	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r4, r0, #0
    bl	GetSjisGlyphWidth
    mov	r1, r8
    add	r5, r1, r0
    cmp	r5, #92
    bgt	.L_skip_12
    mov	r0, sl
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r1, r0
    lsr	r1, r1, #20
    movs	r3, #7
    cmp	r1, #20
    bhi	.L_skip_13
    movs	r3, #8
.L_skip_13:
    add	r0, r4, #0
    mov	r1, r8
    mov	r2, r9
    bl	DrawSjisGlyph
    mov	r8, r5
    b	.L_skip_14
    .ltorg
.L_skip_12:
    movs	r1, #0
    str	r1, [sp, #0]
.L_skip_14:
    add	r6, #2
    b	.L_skip_15
.endif
.L_skip_11:
    ldr	r0, =toupper_table
    add	r0, r5, r0
    ldrb	r1, [r0, #0]
    cmp	r1, r5
    beq	.L_skip_16
    ldrb	r5, [r0, #0]
    movs	r1, #3
    neg	r1, r1
    add	r0, r1, #0
    ldrb	r1, [r7, #8]
    and	r0, r1
    strb	r0, [r7, #8]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    ldr	r1, =font_desc_glyphs
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    str	r0, [r7, #4]
    movs	r0, #2
    mov	r9, r0
    b	.L_skip_17
    .ltorg
.L_skip_16:
    movs	r0, #2
    ldrb	r1, [r7, #8]
    orr	r0, r1
    strb	r0, [r7, #8]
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
    str	r0, [r7, #4]
    movs	r1, #1
    mov	r9, r1
.L_skip_17:
    bl	GetCharacterWidth
.ifdef REGION_JP
    mov	r1, sl
.else
    mov	r1, r8
.endif
    add	r4, r1, r0
    cmp	r4, #92
    bgt	.L_skip_18
.ifdef REGION_JP
    ldr	r0, =card_stats
    add	r0, r8
.else
    mov	r0, sl
.endif
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r1, r0
    lsr	r1, r1, #20
    movs	r3, #7
    cmp	r1, #20
    bhi	.L_skip_19
    movs	r3, #8
.L_skip_19:
    add	r0, r5, #0
.ifdef REGION_JP
    mov	r1, sl
.else
    mov	r1, r8
.endif
    mov	r2, r9
    bl	DrawAsciiGlyph
.ifdef REGION_JP
    mov	sl, r4
.else
    mov	r8, r4
.endif
    b	.L_skip_20
    .ltorg
.L_skip_18:
.ifdef REGION_JP
    movs	r0, #0
    str	r0, [sp, #0]
.else
    movs	r1, #0
    str	r1, [sp, #0]
.endif
.L_skip_20:
    add	r6, #1
.L_skip_15:
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_skip_5
.ifdef REGION_JP
    ldr	r1, [sp, #0]
    cmp	r1, #0
    bne	.L_loop_2
.else
    ldr	r0, [sp, #0]
    cmp	r0, #0
    beq	.L_skip_5
    b	.L_loop_2
.endif
.L_skip_5:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
.ifdef REGION_JP
    .hword 0x0000
.endif
