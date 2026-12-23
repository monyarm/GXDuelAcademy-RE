.file "_F_080A4F50.S"
.thumb
F_080A4F50:
    push	{r4, r5, r6, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r6, [r0, #0]
    add	r4, r6, #0
    add	r4, #88
    ldr	r3, =TextState
    ldr	r5, [r3, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FEFF
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r1, #2
    ldrb	r2, [r3, #8]
    orr	r1, r2
    strb	r1, [r3, #8]
    movs	r0, #1
    ldrb	r2, [r3, #16]
    orr	r0, r2
    strb	r0, [r3, #16]
    ldr	r2, =font_desc_glyphs
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    str	r0, [r3, #4]
    movs	r0, #224
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r2, =0x00000117
    movs	r0, #0
    movs	r1, #4
    add	r3, r4, #0
    bl	DrawText
    ldr	r0, =VRAM + 0x20
    movs	r1, #0
    bl	CopyTextToBg
    b	.L_skip
    .ltorg
.L_loop:
    cmp	r0, #64
    bne	.L_skip_2
    add	r4, #2
    b	.L_skip
.L_skip_2:
    strb	r0, [r5, #0]
    add	r4, #1
    add	r5, #1
.L_skip:
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_loop
    ldr	r0, =TextState
    ldr	r0, [r0, #0]
    bl	GetTextWidth
    add	r0, #7
    asr	r0, r0, #3
    add	r1, r6, #0
    add	r1, #76
    movs	r2, #0
    strh	r0, [r1, #0]
    add	r0, r6, #0
    add	r0, #78
    strh	r2, [r0, #0]
    add	r1, #4
    movs	r0, #30
    strh	r0, [r1, #0]
    add	r0, r6, #0
    add	r0, #82
    strh	r2, [r0, #0]
    add	r0, #4
    strh	r2, [r0, #0]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
