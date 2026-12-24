.file "showAfterAFewTurns.S"
.thumb
ShowAfterAFewTurns:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =DemoDuel
    ldrb	r1, [r0, #0]
    add	r7, r0, #0
    cmp	r1, #1
    beq	.L_skip
    cmp	r1, #1
    bgt	.L_skip_2
    cmp	r1, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r1, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    movs	r0, #32
    movs	r1, #4
    bl	InitTextCanvas
    ldr	r5, =TextState
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r5, #8]
    ldr	r1, =font_desc_glyphs
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    str	r0, [r5, #4]
    ldr	r6, =str_after_a_few_turns
    add	r0, r6, #0
    bl	StringLength
    ldr	r4, =font_desc_width
    ldrb	r3, [r5, #8]
    lsl	r2, r3, #30
    lsr	r1, r2, #31
    lsl	r1, r1, #2
    add	r4, #8
    add	r1, r1, r4
    ldr	r1, [r1, #0]
    mul	r1, r0
    lsr	r0, r1, #31
    add	r1, r1, r0
    asr	r1, r1, #1
    movs	r0, #120
    sub	r0, r0, r1
    ldr	r1, =font_desc_height
    lsr	r2, r2, #31
    lsl	r2, r2, #2
    lsl	r3, r3, #31
    lsr	r3, r3, #31
    lsl	r3, r3, #3
    add	r2, r2, r3
    add	r2, r2, r1
    ldr	r2, [r2, #0]
    lsr	r1, r2, #31
    add	r2, r2, r1
    asr	r2, r2, #1
    movs	r1, #16
    sub	r1, r1, r2
    movs	r2, #135
    add	r3, r6, #0
    bl	DrawText
    ldr	r0, =VRAM + 0x4200
    movs	r1, #0
    bl	CopyTextToBg
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #136
    lsl	r3, r3, #5
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    bl	FadeIn
    cmp	r0, #0
    beq	.L_skip_7
    movs	r0, #0
    strh	r0, [r7, #2]
    ldrb	r0, [r7, #0]
    add	r0, #1
    strb	r0, [r7, #0]
    b	.L_skip_7
.L_skip_5:
    ldrh	r0, [r7, #2]
    add	r0, #1
    strh	r0, [r7, #2]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #180
    bhi	.L_skip_6
    ldr	r2, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #3
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    movs	r3, #163
    lsl	r3, r3, #1
    add	r1, r2, r3
    movs	r0, #128
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
.L_skip_6:
    ldrb	r0, [r7, #0]
    add	r0, #1
    strb	r0, [r7, #0]
    b	.L_skip_7
    .ltorg
.L_skip_4:
    movs	r0, #1
    bl	FadeOut
    cmp	r0, #0
    bne	.L_skip_8
.L_skip_7:
    movs	r0, #0
    b	.L_return
.L_skip_8:
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
