.file "drawCursorPileInfo.S"
.thumb
DrawCursorPileInfo:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	r8, r0
    lsl	r1, r1, #24
    lsr	r7, r1, #24
    mov	ip, r7
    movs	r4, #0
    mov	sl, r4
    ldr	r5, =DuelFieldState
    ldrh	r1, [r5, #4]
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    bl	ClearCursorInfo
    movs	r0, #4
    ldrh	r1, [r5, #4]
    orr	r0, r1
    strh	r0, [r5, #4]
    b	.L_return
    .ltorg
.L_skip_3:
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
    cmp	r7, #12
    beq	.L_skip_4
    cmp	r7, #12
    bgt	.L_skip_5
    cmp	r7, #11
    beq	.L_skip_6
    b	.L_skip_7
    .ltorg
.L_skip_5:
    mov	r0, ip
    cmp	r0, #13
    beq	.L_skip_8
    cmp	r0, #14
    beq	.L_skip_9
    b	.L_skip_7
.L_skip_6:
    ldr	r1, =str_fusion_deck_2
    mov	r9, r1
    ldr	r1, =Duelist
    ldr	r0, =DUELIST_SIZE
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r0, r0, r1
    ldrh	r0, [r0, #30]
    lsl	r0, r0, #21
    lsr	r6, r0, #25
    b	.L_skip_7
    .ltorg
.L_skip_4:
    ldr	r3, =str_deck
    mov	r9, r3
    ldr	r1, =Duelist
    ldr	r0, =DUELIST_SIZE
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r0, r0, r1
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r6, r0, #25
    b	.L_skip_7
    .ltorg
.L_skip_8:
    ldr	r3, =str_graveyard
    mov	r9, r3
    ldr	r1, =Duelist
    ldr	r0, =DUELIST_SIZE
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r0, r0, r1
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r6, r0, #25
    b	.L_skip_7
    .ltorg
.L_skip_9:
    ldr	r3, =str_cards_removed_from_play
    mov	r9, r3
    ldr	r2, =Duelist
    ldr	r0, =DUELIST_SIZE
    mov	r1, r8
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r0, [r1, #31]
    lsr	r2, r0, #3
    add	r1, #32
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r6, r0, #5
    orr	r6, r2
.L_skip_7:
    mov	r0, r9
    bl	GetTextWidth
    add	r7, r0, #0
    add	r5, r6, #0
    mov	r1, sl
    cmp	r1, #0
    bne	.L_skip_10
.L_loop:
.ifdef REGION_JP
    ldr	r1, =SaveData
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
.else
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
.endif
    bne	.L_skip_11
    bl	GetSjisGlyphWidth
    b	.L_skip_12
    .ltorg
.L_skip_11:
    bl	GetCharacterWidth
.L_skip_12:
    add	r4, r4, r0
    add	r0, r5, #0
    movs	r1, #10
    bl	__udivsi3
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    cmp	r5, #0
    bne	.L_loop
.L_skip_10:
    add	r0, r7, r4
.ifndef REGION_JP
    add	r0, #1
.endif
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    mov	r8, r2
    lsr	r0, r0, #19
    add	r0, #1
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r5, =0x00002001
    movs	r0, #1
    movs	r1, #1
    add	r2, r5, #0
    mov	r3, r9
    bl	DrawText
    movs	r0, #1
    movs	r1, #1
    movs	r2, #8
    mov	r3, r9
    bl	DrawText
    mov	r3, sl
    cmp	r3, #0
    bne	.L_skip_13
.ifdef REGION_JP
    ldr	r1, =SaveData
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
.else
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
.endif
    bne	.L_skip_14
    bl	GetSjisGlyphWidth
    sub	r4, r4, r0
    add	r4, #1
    add	r4, r7, r4
    add	r0, r4, #0
    movs	r1, #1
    add	r2, r5, #0
    add	r3, r6, #0
    bl	DrawSjisNumber
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #15
    add	r3, r6, #0
    bl	DrawSjisNumber
    b	.L_skip_13
    .ltorg
.L_skip_14:
    bl	GetCharacterWidth
    sub	r4, r4, r0
    add	r4, #1
    add	r4, r7, r4
    add	r0, r4, #0
    movs	r1, #1
    add	r2, r5, #0
    add	r3, r6, #0
    bl	DrawAsciiNumber
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #15
    add	r3, r6, #0
    bl	DrawAsciiNumber
.L_skip_13:
    ldr	r0, =OBJ_VRAM + 0x2800
    movs	r1, #0
    bl	CopyTextToObj
    ldr	r2, =DuelFieldState
    mov	r0, r8
    strh	r0, [r2, #22]
    movs	r0, #2
    ldrh	r1, [r2, #4]
    orr	r0, r1
    ldr	r1, =0x0000FFFB
    and	r0, r1
    strh	r0, [r2, #4]
    b	.L_return
    .ltorg
.L_skip_2:
    ldrh	r5, [r5, #22]
    mov	r8, r5
    movs	r0, #232
    sub	r0, r0, r5
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    movs	r7, #160
    lsl	r7, r7, #1
    lsr	r0, r5, #5
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    cmp	r5, #0
    beq	.L_skip_15
    cmp	r5, #0
    beq	.L_skip_15
    add	r4, r5, #0
.L_loop_2:
    movs	r0, #145
    lsl	r0, r0, #16
    orr	r0, r6
    movs	r2, #128
    lsl	r2, r2, #7
    add	r1, r2, #0
    add	r2, r7, #0
    orr	r2, r1
    movs	r1, #129
    lsl	r1, r1, #7
    bl	AddOamEntry
    add	r0, r6, #0
    add	r0, #32
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    add	r0, r7, #4
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop_2
.L_skip_15:
    lsl	r0, r5, #5
    cmp	r8, r0
    blt	.L_return
    mov	r3, r8
    sub	r0, r3, r0
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    mov	r8, r1
    lsr	r0, r0, #20
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    cmp	r5, #0
    beq	.L_skip_16
    cmp	r5, #0
    beq	.L_skip_16
    add	r4, r5, #0
.L_loop_3:
    movs	r0, #145
    lsl	r0, r0, #16
    orr	r0, r6
    movs	r2, #128
    lsl	r2, r2, #7
    add	r1, r2, #0
    add	r2, r7, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #64
    bl	AddOamEntry
    add	r0, r6, #0
    add	r0, #16
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    add	r0, r7, #2
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop_3
.L_skip_16:
    lsl	r0, r5, #4
    cmp	r8, r0
    blt	.L_return
    mov	r3, r8
    sub	r0, r3, r0
    lsl	r0, r0, #16
    lsr	r1, r0, #19
    lsl	r1, r1, #24
    lsr	r5, r1, #24
    movs	r1, #224
    lsl	r1, r1, #11
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_17
    add	r0, r5, #1
    lsl	r0, r0, #24
    lsr	r5, r0, #24
.L_skip_17:
    cmp	r5, #0
    beq	.L_return
    cmp	r5, #0
    ble	.L_return
    add	r4, r5, #0
.L_loop_4:
    movs	r0, #145
    lsl	r0, r0, #16
    orr	r0, r6
    movs	r2, #128
    lsl	r2, r2, #7
    add	r1, r2, #0
    add	r2, r7, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #128
    lsl	r1, r1, #8
    bl	AddOamEntry
    add	r0, r6, #0
    add	r0, #8
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    add	r0, r7, #1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop_4
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
