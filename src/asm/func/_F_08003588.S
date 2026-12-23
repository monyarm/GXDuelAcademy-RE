.file "_F_08003588.S"
.thumb
F_08003588:
    push	{r4, r5, lr}
    add	r5, r0, #0
    ldr	r4, =TextState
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
    ldrb	r2, [r4, #8]
    and	r0, r2
    orr	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r4, #8]
    ldr	r2, =font_desc_glyphs
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, r1, r2
    ldr	r0, [r1, #0]
    str	r0, [r4, #4]
    movs	r0, #16
    movs	r1, #62
    movs	r2, #1
    movs	r3, #2
    bl	InitTextCanvasWrap
    movs	r0, #2
    movs	r1, #2
    movs	r2, #7
    add	r3, r5, #0
    bl	DrawText
    ldr	r1, =UnkRam_0200A240
    ldrh	r4, [r4, #14]
    lsl	r0, r4, #22
    lsr	r0, r0, #22
    add	r0, #2
    str	r0, [r1, #32]
    movs	r0, #0
    str	r0, [r1, #28]
    ldr	r0, =OBJ_VRAM + 0x40
    movs	r1, #8
    bl	CopyTextToBg
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
