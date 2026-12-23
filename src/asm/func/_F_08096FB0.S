.file "_F_08096FB0.S"
.thumb
F_08096FB0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    add	r0, r4, #0
    bl	GetTokenName
    add	r5, r0, #0
    bl	StringLength
    add	r6, r0, #0
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    bl	GetTokenNameKana
    add	r5, r0, #0
.L_skip:
    movs	r0, #28
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r2, =TextState
.ifdef REGION_JP
    ldr	r0, =SaveData
    movs	r1, #7
    ldrb	r0, [r0, #0]
    and	r1, r0
.else
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    movs	r0, #74
    eor	r1, r0
.endif
    neg	r1, r1
    lsr	r1, r1, #31
.ifdef REGION_JP
    movs	r0, #2
    neg	r0, r0
.else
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
    cmp	r6, #36
    bgt	.L_skip_2
    ldr	r2, =0x00002003
    mov	r0, r8
    cmp	r0, #0
    bne	.L_skip_3
    add	r2, #5
.L_skip_3:
    movs	r0, #1
    movs	r1, #1
    add	r3, r5, #0
    bl	DrawText
    movs	r0, #1
    movs	r1, #1
    movs	r2, #15
    add	r3, r5, #0
    bl	DrawText
    b	.L_skip_4
    .ltorg
.L_skip_2:
    movs	r6, #1
    movs	r7, #0
.L_loop:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_5
    ldrb	r1, [r5, #0]
    lsl	r4, r1, #8
    ldrb	r3, [r5, #1]
    orr	r4, r3
    ldr	r3, =0x00002C03
    mov	r0, r8
    cmp	r0, #0
    bne	.L_skip_6
    add	r3, #5
.L_skip_6:
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #1
    bl	DrawSjisGlyph
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #1
    ldr	r3, =0x00000C0F
    bl	DrawSjisGlyph
    add	r6, #12
    add	r5, #1
    add	r7, #1
    b	.L_skip_7
    .ltorg
.L_skip_5:
    ldrb	r1, [r5, #0]
    cmp	r1, #32
    beq	.L_skip_8
    ldrb	r0, [r5, #0]
    ldr	r3, =0x00002C03
    mov	r1, r8
    cmp	r1, #0
    bne	.L_skip_9
    add	r3, #5
.L_skip_9:
    add	r1, r6, #0
    movs	r2, #1
    bl	DrawAsciiGlyph
    ldrb	r0, [r5, #0]
    add	r1, r6, #0
    movs	r2, #1
    ldr	r3, =0x00000C0F
    bl	DrawAsciiGlyph
.L_skip_8:
    add	r6, #6
.L_skip_7:
    add	r5, #1
    add	r7, #1
    cmp	r7, #35
    ble	.L_loop
.L_skip_4:
    ldr	r0, =OBJ_VRAM + 0x2800
    movs	r1, #0
    bl	CopyTextToObj
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
