.file "_F_080028F0.S"
.thumb
F_080028F0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    movs	r0, #13
    mov	r9, r0
    movs	r1, #1
    mov	r8, r1
    ldr	r4, =TextState
    movs	r7, #2
    ldrb	r1, [r4, #8]
    orr	r1, r7
    strb	r1, [r4, #8]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldr	r2, =font_desc_glyphs
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    str	r0, [r4, #4]
    ldr	r5, =rom_game_code + 0x2
    ldrh	r1, [r5, #0]
    lsr	r0, r1, #8
    cmp	r0, #74
    bne	.L_skip
    mov	r0, sl
    bl	GetTokenName
    add	r6, r0, #0
    movs	r7, #1
    ldrh	r5, [r5, #0]
    lsr	r0, r5, #8
    cmp	r0, #74
    bne	.L_skip_2
    ldr	r1, =SaveData
    mov	r0, r8
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    mov	r0, sl
    bl	GetTokenNameKana
    add	r6, r0, #0
.L_skip_2:
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    cmp	r7, #0
    bne	.L_skip_5
    b	.L_skip_4
.L_skip_5:
    ldr	r1, =card_stats
    mov	r2, sl
    lsl	r0, r2, #2
    add	r0, r0, r1
    mov	sl, r0
.L_loop:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #8
    ldrb	r2, [r6, #1]
    orr	r0, r2
    add	r4, r0, #0
    bl	GetSjisGlyphWidth
    mov	r1, r9
    add	r5, r1, r0
    cmp	r5, #92
    bgt	.L_skip_6
    mov	r2, sl
    ldr	r1, [r2, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r1, r0
    lsr	r1, r1, #20
    movs	r3, #7
    cmp	r1, #20
    bhi	.L_skip_7
    movs	r3, #8
.L_skip_7:
    add	r0, r4, #0
    mov	r1, r9
    mov	r2, r8
    bl	DrawSjisGlyph
    mov	r9, r5
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r7, #0
.L_skip_8:
    add	r6, #2
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_skip_4
    cmp	r7, #0
    bne	.L_loop
    b	.L_skip_4
.L_skip:
    mov	r0, sl
    bl	GetTokenName
    add	r6, r0, #0
    movs	r0, #1
    str	r0, [sp, #0]
    ldrb	r0, [r4, #8]
    orr	r0, r7
    strb	r0, [r4, #8]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    ldr	r2, =font_desc_glyphs
    add	r1, r1, r2
    ldr	r0, [r1, #0]
    str	r0, [r4, #4]
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_skip_4
    add	r7, r4, #0
.L_loop_2:
    ldrb	r5, [r6, #0]
    ldr	r0, =toupper_table
    add	r0, r5, r0
    ldrb	r1, [r0, #0]
    cmp	r1, r5
    beq	.L_skip_9
    ldrb	r5, [r0, #0]
    movs	r2, #3
    neg	r2, r2
    add	r0, r2, #0
    ldrb	r1, [r7, #8]
    and	r0, r1
    strb	r0, [r7, #8]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    ldr	r2, =font_desc_glyphs
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    str	r0, [r7, #4]
    movs	r0, #2
    b	.L_skip_10
    .ltorg
.L_skip_9:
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
    ldr	r2, =font_desc_glyphs
    add	r1, r1, r2
    ldr	r0, [r1, #0]
    str	r0, [r7, #4]
    movs	r0, #1
.L_skip_10:
    mov	r8, r0
    bl	GetCharacterWidth
    mov	r1, r9
    add	r4, r1, r0
    cmp	r4, #92
    bgt	.L_skip_11
    ldr	r1, =card_stats
    mov	r2, sl
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r1, r0
    lsr	r1, r1, #20
    movs	r3, #7
    cmp	r1, #20
    bhi	.L_skip_12
    movs	r3, #8
.L_skip_12:
    add	r0, r5, #0
    mov	r1, r9
    mov	r2, r8
    bl	DrawAsciiGlyph
    mov	r9, r4
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    movs	r0, #0
    str	r0, [sp, #0]
.L_skip_13:
    add	r6, #1
    ldrb	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, [sp, #0]
    cmp	r1, #0
    bne	.L_loop_2
.L_skip_4:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
