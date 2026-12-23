.file "_F_080898E0.S"
.thumb
F_080898E0:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    ldr	r2, =VRAM + 0x2
    movs	r0, #80
    movs	r1, #0
.L_loop_2:
    add	r4, r2, #0
    add	r4, #64
    add	r5, r1, #1
    movs	r3, #27
.L_loop:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    strh	r1, [r2, #0]
    add	r2, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop
    add	r2, r4, #0
    add	r1, r5, #0
    cmp	r1, #1
    ble	.L_loop_2
    movs	r0, #28
    movs	r1, #2
    bl	InitTextCanvas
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
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #8]
    ldr	r1, =font_desc_glyphs
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    add	r0, r6, #0
    bl	GetTextWidth
    movs	r4, #224
    sub	r4, r4, r0
    lsr	r0, r4, #31
    add	r4, r4, r0
    asr	r4, r4, #1
    ldr	r2, =0x00002008
    add	r0, r4, #0
    movs	r1, #6
    add	r3, r6, #0
    bl	DrawText
    add	r0, r4, #0
    movs	r1, #6
    movs	r2, #7
    add	r3, r6, #0
    bl	DrawText
    ldr	r0, =VRAM + 0x4A00
    movs	r1, #0
    bl	CopyTextToBg
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
