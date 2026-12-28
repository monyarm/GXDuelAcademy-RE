.file "drawPdaSettingNames.S"
.thumb
DrawPdaSettingNames:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r1, =TextState
    add	r1, #44
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #0
    mov	r8, r0
    ldr	r1, =OBJ_VRAM
    mov	sl, r1
    b	.L_skip
    .ltorg
.L_loop:
    ldr	r4, =TextState
    movs	r0, #2
    ldrb	r2, [r4, #8]
    orr	r0, r2
    strb	r0, [r4, #8]
    movs	r0, #16
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r1, =pda_setting_names
    mov	r2, r8
    lsl	r0, r2, #2
    add	r7, r0, r1
    ldr	r0, [r7, #0]
    bl	GetTextWidth
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #3
    mov	r9, r1
    cmp	r0, #81
    bls	.L_skip_2
    movs	r2, #3
    neg	r2, r2
    add	r0, r2, #0
    ldrb	r1, [r4, #8]
    and	r0, r1
    strb	r0, [r4, #8]
    ldr	r0, [r7, #0]
    bl	GetTextWidth
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r2, #4
    mov	r9, r2
.L_skip_2:
    movs	r6, #120
    sub	r6, r6, r0
    lsr	r0, r6, #31
    add	r6, r6, r0
    asr	r6, r6, #1
    ldr	r3, [r7, #0]
    add	r0, r6, #0
    mov	r1, r9
    ldr	r2, =TEXT_OUTLINE | TEXT_WHITE
    bl	DrawText
    mov	r0, r8
    lsl	r4, r0, #1
    lsl	r5, r0, #17
    lsr	r5, r5, #11
    movs	r1, #136
    lsl	r1, r1, #1
    add	r0, r5, r1
    lsl	r0, r0, #5
    add	r0, sl
    movs	r1, #0
    movs	r2, #1
    bl	CopyCanvasRows
    add	r4, #1
    lsl	r4, r4, #16
    lsr	r4, r4, #11
    movs	r2, #136
    lsl	r2, r2, #1
    add	r0, r4, r2
    lsl	r0, r0, #5
    add	r0, sl
    movs	r1, #1
    movs	r2, #1
    bl	CopyCanvasRows
    movs	r0, #16
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r3, [r7, #0]
    add	r0, r6, #0
    mov	r1, r9
    movs	r2, #8
    bl	DrawText
    movs	r0, #128
    lsl	r0, r0, #1
    add	r5, r5, r0
    lsl	r5, r5, #5
    add	r5, sl
    add	r0, r5, #0
    movs	r1, #0
    movs	r2, #1
    bl	CopyCanvasRows
    movs	r1, #128
    lsl	r1, r1, #1
    add	r4, r4, r1
    lsl	r4, r4, #5
    add	r4, sl
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #1
    bl	CopyCanvasRows
    movs	r2, #1
    add	r8, r2
.L_skip:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_3
    mov	r0, r8
    cmp	r0, #4
    ble	.L_loop
    b	.L_skip_4
    .ltorg
.L_skip_3:
    mov	r1, r8
    cmp	r1, #3
    ble	.L_loop
.L_skip_4:
    ldr	r2, =TextState
    mov	sl, r2
.ifdef REGION_JP
    movs	r0, #2
    ldrb	r1, [r2, #8]
    orr	r0, r1
.else
    movs	r5, #2
    ldrb	r0, [r2, #8]
    orr	r0, r5
.endif
    strb	r0, [r2, #8]
    movs	r0, #8
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r7, =str_manual
    add	r0, r7, #0
    bl	GetTextWidth
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.ifdef REGION_JP
    movs	r2, #3
    mov	r9, r2
    cmp	r0, #51
    bls	.L_jp
.else
    movs	r1, #3
    mov	r9, r1
    cmp	r0, #51
    bls	.L_skip_5
.endif
    movs	r0, #3
    neg	r0, r0
.ifdef REGION_JP
    mov	r1, sl
    ldrb	r1, [r1, #8]
    and	r0, r1
    mov	r2, sl
    strb	r0, [r2, #8]
    movs	r0, #4
    mov	r9, r0
.L_jp:
    ldr	r1, =TEXT_OUTLINE | TEXT_WHITE
    mov	r8, r1
.else
    mov	r2, sl
    ldrb	r2, [r2, #8]
    and	r0, r2
    mov	r1, sl
    strb	r0, [r1, #8]
    movs	r2, #4
    mov	r9, r2
.L_skip_5:
    ldr	r0, =TEXT_OUTLINE | TEXT_WHITE
    mov	r8, r0
.endif
    movs	r0, #1
    mov	r1, r9
    mov	r2, r8
    add	r3, r7, #0
    bl	DrawText
    movs	r0, #1
    mov	r1, r9
    movs	r2, #8
    add	r3, r7, #0
    bl	DrawText
    ldr	r0, =OBJ_VRAM + 0x4800
    movs	r1, #0
    movs	r2, #1
    bl	CopyCanvasRows
    ldr	r0, =OBJ_VRAM + 0x4C00
    movs	r1, #1
    movs	r2, #1
    bl	CopyCanvasRows
    movs	r0, #8
    movs	r1, #2
    bl	InitTextCanvas
.ifdef REGION_JP
    sub	r7, #8
.else
    sub	r7, #6
.endif
    add	r0, r7, #0
    bl	GetTextWidth
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r4, #63
    sub	r4, r4, r0
    add	r0, r4, #0
    mov	r1, r9
    mov	r2, r8
    add	r3, r7, #0
    bl	DrawText
    add	r0, r4, #0
    mov	r1, r9
    movs	r2, #8
    add	r3, r7, #0
    bl	DrawText
    ldr	r0, =OBJ_VRAM + 0x4A00
    movs	r1, #0
    movs	r2, #1
    bl	CopyCanvasRows
    ldr	r0, =OBJ_VRAM + 0x4E00
    movs	r1, #1
    movs	r2, #1
    bl	CopyCanvasRows
.ifdef REGION_JP
    movs	r0, #2
    mov	r2, sl
    ldrb	r2, [r2, #8]
    orr	r0, r2
    mov	r1, sl
.else
    mov	r1, sl
    ldrb	r0, [r1, #8]
    orr	r0, r5
.endif
    strb	r0, [r1, #8]
    movs	r0, #8
    movs	r1, #2
    bl	InitTextCanvas
.ifdef REGION_JP
    ldr	r2, =0x00000AD6
    add	r5, r7, r2
    add	r0, r5, #0
.else
    ldr	r2, =0x00000A02
    add	r6, r7, r2
    add	r0, r6, #0
.endif
    bl	GetTextWidth
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.ifdef REGION_JP
    movs	r6, #64
    sub	r4, r6, r0
.else
    movs	r5, #64
    sub	r4, r5, r0
.endif
    lsr	r0, r4, #31
    add	r4, r4, r0
    asr	r4, r4, #1
    add	r0, r4, #0
    movs	r1, #3
    mov	r2, r8
.ifdef REGION_JP
    add	r3, r5, #0
.else
    add	r3, r6, #0
.endif
    bl	DrawText
    add	r0, r4, #0
    movs	r1, #3
    movs	r2, #8
.ifdef REGION_JP
    add	r3, r5, #0
    bl	DrawText
    ldr	r0, =0x06015000
    movs	r1, #0
    movs	r2, #1
    bl	CopyCanvasRows
    ldr	r0, =0x06015400
    movs	r1, #1
    movs	r2, #1
    bl	CopyCanvasRows
    movs	r0, #8
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r0, =0x00000ADC
    add	r5, r7, r0
    add	r0, r5, #0
    bl	GetTextWidth
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    sub	r4, r6, r0
    lsr	r0, r4, #31
    add	r4, r4, r0
    asr	r4, r4, #1
    add	r0, r4, #0
    movs	r1, #3
    mov	r2, r8
    add	r3, r5, #0
    bl	DrawText
    add	r0, r4, #0
    movs	r1, #3
    movs	r2, #8
    add	r3, r5, #0
    bl	DrawText
    ldr	r0, =0x06015200
    movs	r1, #0
    movs	r2, #1
    bl	CopyCanvasRows
    ldr	r0, =0x06015600
    movs	r1, #1
    movs	r2, #1
    bl	CopyCanvasRows
    movs	r0, #2
    mov	r1, sl
    ldrb	r1, [r1, #8]
    orr	r0, r1
    mov	r2, sl
    strb	r0, [r2, #8]
    movs	r0, #8
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r0, =0x00000AE2
    add	r5, r7, r0
    add	r0, r5, #0
    bl	GetTextWidth
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    sub	r4, r6, r0
    lsr	r0, r4, #31
    add	r4, r4, r0
    asr	r4, r4, #1
    add	r0, r4, #0
    movs	r1, #3
    mov	r2, r8
    add	r3, r5, #0
    bl	DrawText
    add	r0, r4, #0
    movs	r1, #3
    movs	r2, #8
    add	r3, r5, #0
.else
    add	r3, r6, #0
.endif
    bl	DrawText
    ldr	r0, =OBJ_VRAM + 0x5800
    movs	r1, #0
    movs	r2, #1
    bl	CopyCanvasRows
    ldr	r0, =OBJ_VRAM + 0x5C00
    movs	r1, #1
    movs	r2, #1
    bl	CopyCanvasRows
    movs	r0, #8
    movs	r1, #2
    bl	InitTextCanvas
.ifdef REGION_JP
    ldr	r1, =0x00000AE6
    add	r4, r7, r1
.else
    ldr	r0, =0x00000A06
    add	r4, r7, r0
.endif
    add	r0, r4, #0
    bl	GetTextWidth
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.ifdef REGION_JP
    sub	r6, r6, r0
    lsr	r0, r6, #31
    add	r6, r6, r0
    asr	r6, r6, #1
    add	r0, r6, #0
.else
    sub	r5, r5, r0
    lsr	r0, r5, #31
    add	r5, r5, r0
    asr	r5, r5, #1
    add	r0, r5, #0
.endif
    movs	r1, #3
    mov	r2, r8
    add	r3, r4, #0
    bl	DrawText
.ifdef REGION_JP
    add	r0, r6, #0
.else
    add	r0, r5, #0
.endif
    movs	r1, #3
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    ldr	r0, =OBJ_VRAM + 0x5A00
    movs	r1, #0
    movs	r2, #1
    bl	CopyCanvasRows
    ldr	r0, =OBJ_VRAM + 0x5E00
    movs	r1, #1
    movs	r2, #1
    bl	CopyCanvasRows
    mov	r1, sl
    add	r1, #44
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r1, =OBJ_PLTT + 0x10
    movs	r0, #0
    strh	r0, [r1, #0]
    add	r1, #32
    ldr	r2, =0x0000FFFF
    add	r0, r2, #0
    strh	r0, [r1, #0]
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
