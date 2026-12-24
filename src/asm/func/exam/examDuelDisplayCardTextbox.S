.file "examDuelDisplayCardTextbox.S"
.thumb
ExamDuelDisplayCardTextbox:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r6, [r0, #0]
    movs	r5, #8
    ldr	r2, =0x000004E4
    add	r4, r6, r2
    ldrh	r3, [r6, #34]
    lsl	r1, r3, #2
    movs	r2, #155
    lsl	r2, r2, #2
    add	r0, r6, r2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    str	r0, [r4, #0]
    movs	r3, #159
    lsl	r3, r3, #3
    add	r1, r6, r3
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r0, [r4, #0]
    bl	GetTextWidth
    add	r0, #2
    ldr	r2, =0x000004FA
    add	r1, r6, r2
    strh	r0, [r1, #0]
    ldr	r3, =0x00000544
    add	r1, r6, r3
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r2, =TextState
    movs	r1, #2
    ldrb	r3, [r2, #8]
    orr	r1, r3
    strb	r1, [r2, #8]
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r2, #16]
    and	r0, r3
    strb	r0, [r2, #16]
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
    movs	r0, #30
    movs	r1, #2
    movs	r2, #0
    movs	r3, #2
    bl	InitTextCanvasClip
    ldr	r0, [r4, #0]
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =0x000004E4
    add	r4, r6, r0
.L_loop:
    add	r0, r4, #0
    add	r1, r5, #0
    bl	DrawOutlinedCharacter
    add	r5, r5, r0
    ldr	r0, [r4, #0]
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    cmp	r5, #223
    ble	.L_loop
.L_skip:
    ldr	r0, =OBJ_VRAM + 0x7800
    movs	r1, #0
    bl	CopyTextToObj
    cmp	r5, #162
    ble	.L_skip_2
    ldr	r2, =0x00000544
    add	r1, r6, r2
    movs	r0, #32
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    ldr	r0, =0x000004FC
    add	r1, r6, r0
    movs	r0, #60
    strh	r0, [r1, #0]
.L_skip_2:
    cmp	r5, #223
    ble	.L_skip_3
    sub	r5, #224
    ldr	r2, =0x000004E4
    add	r1, r6, r2
    ldr	r3, [r1, #0]
    sub	r2, r3, #2
    movs	r0, #0
    ldrsb	r0, [r2, r0]
    cmp	r0, #0
    bge	.L_skip_4
    str	r2, [r1, #0]
    bl	GetSjisGlyphWidth
    sub	r0, r5, r0
    ldr	r3, =0x000004F6
    add	r1, r6, r3
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    sub	r0, r3, #1
    str	r0, [r1, #0]
    bl	GetCharacterWidth
    sub	r0, r5, r0
    ldr	r2, =0x000004F6
    add	r1, r6, r2
.L_skip_5:
    strh	r0, [r1, #0]
.L_skip_3:
    movs	r7, #0
    movs	r0, #152
    lsl	r0, r0, #15
    mov	r8, r0
.L_loop_2:
    lsl	r5, r7, #5
    mov	r1, r8
    asr	r0, r1, #16
    lsl	r4, r7, #2
    movs	r3, #240
    lsl	r3, r3, #2
    add	r2, r4, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #138
    bl	AllocateSprite
    movs	r1, #160
    lsl	r1, r1, #3
    add	r2, r6, r1
    add	r2, r2, r4
    str	r0, [r2, #0]
    ldr	r1, =table_17D7178
    ldrh	r1, [r1, #12]
    strh	r1, [r0, #10]
    ldr	r1, [r2, #0]
    movs	r0, #240
    ldrb	r3, [r1, #9]
    orr	r0, r3
    strb	r0, [r1, #9]
    ldr	r3, [r2, #0]
    movs	r0, #31
    ldrh	r1, [r3, #20]
    and	r0, r1
    movs	r1, #64
    orr	r0, r1
    strh	r0, [r3, #20]
    ldr	r2, [r2, #0]
    movs	r0, #96
    ldrh	r3, [r2, #20]
    and	r0, r3
    movs	r1, #1
    orr	r0, r1
    strh	r0, [r2, #20]
    lsl	r1, r7, #1
    movs	r2, #157
    lsl	r2, r2, #3
    add	r0, r6, r2
    add	r0, r0, r1
    strh	r5, [r0, #0]
    movs	r3, #128
    lsl	r3, r3, #14
    add	r8, r3
    add	r7, #1
    cmp	r7, #6
    bls	.L_loop_2
    ldr	r1, =0x00000544
    add	r0, r6, r1
    movs	r1, #9
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #16
    orr	r1, r2
    strb	r1, [r0, #0]
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
