.file "_F_0809BBD4.S"
.thumb
F_0809BBD4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r4, r0, #0
    add	r6, r1, #0
    add	r7, r2, #0
    movs	r0, #32
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r2, =TextState
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r2, #8]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r1, =font_desc_glyphs
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    add	r0, r4, #0
    bl	GetTextWidth
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    movs	r1, #120
    sub	r5, r1, r0
    ldr	r0, =0x00002001
    mov	r8, r0
    add	r0, r5, #0
    movs	r1, #2
    mov	r2, r8
    add	r3, r4, #0
    bl	DrawText
    add	r0, r5, #0
    movs	r1, #2
    movs	r2, #15
    add	r3, r4, #0
    bl	DrawText
    ldr	r0, =OBJ_VRAM + 0x3800
    movs	r1, #0
    bl	CopyTextToObj
    cmp	r6, #0
    beq	.L_skip
    movs	r0, #16
    movs	r1, #2
    bl	InitTextCanvas
    add	r0, r6, #0
    bl	GetTextWidth
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    movs	r1, #64
    sub	r5, r1, r0
    add	r0, r5, #0
    movs	r1, #2
    mov	r2, r8
    add	r3, r6, #0
    bl	DrawText
    add	r0, r5, #0
    movs	r1, #2
    movs	r2, #15
    add	r3, r6, #0
    bl	DrawText
    ldr	r0, =OBJ_VRAM + 0x5200
    movs	r1, #0
    bl	CopyTextToObj
.L_skip:
    cmp	r7, #0
    beq	.L_return
    movs	r0, #16
    movs	r1, #2
    bl	InitTextCanvas
    add	r0, r7, #0
    bl	GetTextWidth
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    movs	r1, #64
    sub	r5, r1, r0
    add	r0, r5, #0
    movs	r1, #2
    mov	r2, r8
    add	r3, r7, #0
    bl	DrawText
    add	r0, r5, #0
    movs	r1, #2
    movs	r2, #15
    add	r3, r7, #0
    bl	DrawText
    ldr	r0, =OBJ_VRAM + 0x5A00
    movs	r1, #0
    bl	CopyTextToObj
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
