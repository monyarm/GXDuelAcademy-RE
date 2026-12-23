.file "_F_0800040C.S"
.thumb
F_0800040C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r1, r0, #0
    ldr	r0, =SysState
    movs	r2, #236
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldr	r5, [r0, #0]
    cmp	r5, #0
    bne	.L_skip
    b	.L_return
.L_skip:
    ldr	r0, [r5, #16]
    lsl	r1, r1, #2
    add	r0, r1, r0
    ldr	r7, [r0, #0]
    ldr	r0, [r5, #20]
    mov	r9, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r3, [r5, #4]
    lsl	r0, r3, #26
    lsr	r0, r0, #26
    sub	r0, #3
    movs	r1, #2
    bl	InitTextCanvas
    ldrb	r1, [r5, #4]
    lsl	r0, r1, #26
    lsr	r0, r0, #23
    add	r4, r0, #0
    sub	r4, #24
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldrb	r2, [r5, #4]
    lsl	r0, r2, #26
    lsr	r0, r0, #26
    movs	r1, #2
    bl	InitTextCanvas
    ldrb	r3, [r5, #4]
    lsl	r0, r3, #26
    lsr	r4, r0, #23
.L_skip_3:
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    add	r0, r7, #0
    bl	GetTextWidth
    sub	r1, r4, #1
    cmp	r0, r1
    bcs	.L_skip_4
    movs	r6, #1
    movs	r3, #2
    mov	r8, r3
    b	.L_skip_5
    .ltorg
.L_skip_4:
    movs	r6, #0
    movs	r0, #3
    mov	r8, r0
.L_skip_5:
    ldr	r2, =TextState
    movs	r1, #1
    ldrb	r0, [r2, #16]
    orr	r0, r1
    strb	r0, [r2, #16]
    add	r0, r6, #0
    and	r0, r1
    lsl	r0, r0, #1
    movs	r1, #3
    neg	r1, r1
    ldrb	r3, [r2, #8]
    and	r1, r3
    orr	r1, r0
    strb	r1, [r2, #8]
    movs	r0, #125
    neg	r0, r0
    ldrb	r3, [r2, #15]
    and	r0, r3
    strb	r0, [r2, #15]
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
    lsl	r4, r6, #24
    lsl	r2, r6, #8
    movs	r0, #1
    orr	r2, r0
    movs	r0, #0
    movs	r1, #0
    add	r3, r7, #0
    bl	MeasureText
    lsl	r1, r0, #16
    ldr	r0, [r5, #20]
    cmp	r0, #0
    beq	.L_skip_6
    movs	r6, #0
    b	.L_skip_7
    .ltorg
.L_skip_6:
    ldrb	r2, [r5, #4]
    lsl	r0, r2, #26
    lsr	r0, r0, #24
    lsr	r1, r1, #17
    sub	r6, r0, r1
.L_skip_7:
    add	r0, r6, #1
    mov	r1, r8
    add	r1, #1
    lsr	r4, r4, #24
    lsl	r4, r4, #8
    movs	r3, #2
    add	r2, r4, #0
    orr	r2, r3
    add	r3, r7, #0
    bl	DrawText
    movs	r0, #1
    orr	r4, r0
    add	r0, r6, #0
    mov	r1, r8
    add	r2, r4, #0
    add	r3, r7, #0
    bl	DrawText
    movs	r0, #1
    ldrh	r3, [r5, #12]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_8
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #30
    lsr	r0, r0, #29
    ldr	r1, =REG_BG0CNT
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #12
    and	r0, r1
    lsl	r0, r0, #12
    ldrh	r2, [r5, #0]
    lsr	r1, r2, #2
    add	r1, #8
    lsl	r1, r1, #5
    movs	r2, #192
    lsl	r2, r2, #19
    add	r1, r1, r2
    add	r0, r0, r1
    movs	r1, #0
    bl	DrawTextOnBg
    b	.L_skip_9
    .ltorg
.L_skip_8:
    ldrh	r3, [r5, #0]
    lsr	r0, r3, #2
    lsl	r0, r0, #5
    ldr	r1, =OBJ_VRAM + 0x80
    add	r0, r0, r1
    movs	r1, #0
    bl	DrawTextOnObj
.L_skip_9:
    ldr	r0, [r5, #20]
    cmp	r0, #0
    beq	.L_return
    add	r0, r9
    ldr	r3, [r0, #0]
    movs	r0, #1
    ldrh	r2, [r5, #12]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_10
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #30
    lsr	r0, r0, #29
    ldr	r1, =REG_BG0CNT
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #12
    and	r0, r1
    lsl	r0, r0, #12
    ldrh	r5, [r5, #0]
    lsr	r1, r5, #2
    add	r1, #4
    lsl	r1, r1, #5
    movs	r2, #192
    lsl	r2, r2, #19
    add	r1, r1, r2
    add	r0, r0, r1
    add	r1, r3, #0
    movs	r2, #128
    bl	CopyData
    b	.L_return
    .ltorg
.L_skip_10:
    ldrh	r5, [r5, #0]
    lsr	r0, r5, #2
    lsl	r0, r0, #5
    ldr	r2, =OBJ_VRAM + 0x40
    add	r0, r0, r2
    add	r1, r3, #0
    movs	r2, #2
    movs	r3, #2
    bl	LoadTiles2D
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
