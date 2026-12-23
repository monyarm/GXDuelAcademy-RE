.file "_F_080986D8.S"
.thumb
F_080986D8:
    push	{r4, lr}
    sub	sp, #4
    add	r4, r0, #0
    ldr	r1, =DuelFieldState
    movs	r0, #0
    strh	r0, [r1, #10]
    strh	r0, [r1, #12]
    strh	r0, [r1, #30]
    movs	r0, #32
    movs	r1, #2
    movs	r2, #1
    movs	r3, #2
    bl	InitTextCanvasWrap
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
    cmp	r4, #0
    beq	.L_skip
    ldr	r3, =0x0000100C
    str	r4, [sp, #0]
    movs	r0, #2
    movs	r1, #2
    movs	r2, #32
    bl	F_08098504
    ldr	r0, =OBJ_VRAM + 0x7800
    movs	r1, #0
    bl	CopyTextToBg
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r0, =OBJ_VRAM + 0x7800
    movs	r1, #128
    lsl	r1, r1, #4
    bl	FastClearMemory
.L_skip_2:
    ldr	r0, =DuelFieldState
    movs	r2, #128
    lsl	r2, r2, #3
    add	r1, r2, #0
    ldrh	r3, [r0, #4]
    orr	r1, r3
    strh	r1, [r0, #4]
    add	sp, #4
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
