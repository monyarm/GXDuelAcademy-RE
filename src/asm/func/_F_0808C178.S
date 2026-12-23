.file "_F_0808C178.S"
.thumb
F_0808C178:
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    movs	r6, #7
    movs	r7, #0
    cmp	r4, #0
    bge	.L_skip
    bl	F_0800DB40
    add	r4, r4, r0
    b	.L_skip_2
.L_skip:
    bl	F_0800DB40
    cmp	r4, r0
    blt	.L_skip_2
    bl	F_0800DB40
    sub	r4, r0, r4
.L_skip_2:
    ldr	r1, =D_097D94A0
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    movs	r4, #1
    lsl	r4, r0
    bl	GetEffectEventName
    add	r5, r0, #0
    ldr	r0, =ScreenWork
    ldr	r1, [r0, #12]
    movs	r0, #1
    neg	r0, r0
    cmp	r1, r0
    beq	.L_skip_3
    movs	r6, #6
.L_skip_3:
    and	r4, r1
    cmp	r4, #0
    bne	.L_skip_4
    movs	r6, #2
.L_skip_4:
    add	r0, r5, #0
    bl	GetTextWidth
    cmp	r0, #208
    ble	.L_skip_5
    movs	r7, #1
.L_skip_5:
    movs	r0, #26
    movs	r1, #4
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
    movs	r3, #1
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
    movs	r3, #1
    lsr	r1, r1, #31
    sub	r0, #76
.endif
    ldrb	r4, [r2, #8]
    and	r0, r4
    orr	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r4, =font_desc_glyphs
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #0]
    str	r0, [r2, #4]
    add	r2, #44
    ldrb	r0, [r2, #0]
    orr	r3, r0
    strb	r3, [r2, #0]
    cmp	r7, #0
    beq	.L_skip_6
    ldr	r2, =0x00002008
    movs	r0, #2
    movs	r1, #4
    add	r3, r5, #0
    bl	DrawText
    movs	r0, #2
    movs	r1, #4
    add	r2, r6, #0
    add	r3, r5, #0
    bl	DrawText
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r2, =0x00002008
    movs	r0, #2
    movs	r1, #10
    add	r3, r5, #0
    bl	DrawText
    movs	r0, #2
    movs	r1, #10
    add	r2, r6, #0
    add	r3, r5, #0
    bl	DrawText
.L_skip_7:
    ldr	r1, =ScreenWork
    movs	r0, #104
    ldrh	r1, [r1, #2]
    mul	r0, r1
    lsl	r0, r0, #5
    ldr	r1, =VRAM + 0x4DE0
    add	r0, r0, r1
    movs	r1, #0
    bl	CopyTextToBg
    ldr	r1, =TextState
    add	r1, #44
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
