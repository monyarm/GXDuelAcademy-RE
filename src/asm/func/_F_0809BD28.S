.file "_F_0809BD28.S"
.thumb
F_0809BD28:
    push	{r4, r5, r6, r7, lr}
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
    movs	r0, #16
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r4, =str_yes
    add	r0, r4, #0
    bl	GetTextWidth
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    movs	r5, #60
    sub	r7, r5, r0
    ldr	r6, =0x00002001
    add	r0, r7, #0
    movs	r1, #2
    add	r2, r6, #0
    add	r3, r4, #0
    bl	DrawText
    add	r0, r7, #0
    movs	r1, #2
    movs	r2, #15
    add	r3, r4, #0
    bl	DrawText
    ldr	r0, =OBJ_VRAM + 0x6A00
    movs	r1, #0
    bl	CopyTextToObj
    movs	r0, #16
    movs	r1, #2
    bl	InitTextCanvas
    .ifdef REGION_JP
    add	r4, #6
    .else
    add	r4, #4
    .endif
    add	r0, r4, #0
    bl	GetTextWidth
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    sub	r7, r5, r0
    add	r0, r7, #0
    movs	r1, #2
    add	r2, r6, #0
    add	r3, r4, #0
    bl	DrawText
    add	r0, r7, #0
    movs	r1, #2
    movs	r2, #15
    add	r3, r4, #0
    bl	DrawText
    ldr	r0, =OBJ_VRAM + 0x7200
    movs	r1, #0
    bl	CopyTextToObj
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
