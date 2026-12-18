.file "drawCardArtWithDescription.S"
.thumb
DrawCardArtWithDescription:
    push	{r4, r5, r6, lr}
    sub	sp, #256
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r4, r0, #0
    movs	r6, #0
    movs	r2, #127
    and	r2, r4
    add	r0, r2, #0
    sub	r0, #100
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #26
    bhi	.L_skip
    movs	r6, #1
.L_skip:
    ldr	r3, =PlayerDuelData
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r5, r0, #17
    cmp	r6, #0
    bne	.L_skip_2
    movs	r1, #192
    lsl	r1, r1, #1
    add	r0, r5, #0
    movs	r2, #11
    bl	BlitCardSpriteDirect
    ldr	r0, =OBJ_VRAM + 0x6400
    movs	r1, #128
    lsl	r1, r1, #2
    bl	FastClearMemory
    ldr	r4, =TextState
    movs	r0, #2
    ldrb	r1, [r4, #8]
    orr	r0, r1
    strb	r0, [r4, #8]
    add	r4, #44
    movs	r0, #1
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #16
    movs	r1, #64
    movs	r2, #1
    movs	r3, #2
    bl	F_080DEF70
    ldr	r1, =card_desc_offsets - 0x4
    lsl	r0, r5, #2
    add	r0, r0, r1
    ldr	r3, [r0, #0]
    ldr	r0, =card_descriptions
    add	r3, r3, r0
    movs	r0, #2
    movs	r1, #0
    movs	r2, #7
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r1, #192
    lsl	r1, r1, #1
    add	r0, r5, #0
    movs	r2, #11
    bl	RenderCardSpriteToVram
    ldr	r0, =OBJ_VRAM + 0x6400
    movs	r1, #128
    lsl	r1, r1, #2
    bl	FastClearMemory
    ldr	r4, =TextState
    movs	r0, #2
    ldrb	r1, [r4, #8]
    orr	r0, r1
    strb	r0, [r4, #8]
    add	r4, #44
    movs	r0, #1
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #16
    movs	r1, #64
    movs	r2, #1
    movs	r3, #2
    bl	F_080DEF70
    add	r0, r5, #0
    mov	r1, sp
    bl	FormatSpecialSummonDescription
    movs	r0, #2
    movs	r1, #0
    movs	r2, #7
    mov	r3, sp
.L_skip_3:
    bl	F_080E03B8
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    ldr	r5, =DuelFieldState
    ldr	r0, =TextState
    ldrh	r0, [r0, #14]
    lsl	r0, r0, #22
.L_loop:
    lsr	r2, r0, #22
    str	r2, [r5, #52]
    add	r0, r5, #0
    add	r0, #49
    movs	r1, #0
    strb	r1, [r0, #0]
    sub	r0, #1
    strb	r1, [r0, #0]
    sub	r0, #3
    strb	r1, [r0, #0]
    add	r1, r2, #0
    add	r0, r1, #0
    asr	r4, r0, #3
    movs	r0, #7
    and	r2, r0
    cmp	r2, #0
    beq	.L_skip_4
    add	r4, #1
.L_skip_4:
    add	r2, r4, #0
    cmp	r4, #13
    ble	.L_skip_5
    movs	r2, #13
.L_skip_5:
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    ldr	r0, =OBJ_VRAM + 0x6600
    movs	r1, #0
    bl	BlitTilesToVram
    ldr	r0, =OBJ_PLTT + 0xE0
    ldr	r1, =ui_system_debug_font_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    add	r0, r4, #1
    str	r0, [r5, #52]
    add	sp, #256
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
