.file "measureTextBox.S"
.thumb
MeasureTextBox:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    mov	r8, r0
    add	r3, r1, #0
    ldr	r0, =SysState
    movs	r1, #232
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_return
    ldr	r0, [r0, #20]
    lsr	r7, r0, #1
    movs	r1, #1
    and	r7, r1
    movs	r1, #2
    and	r0, r1
    movs	r4, #2
    cmp	r0, #0
    beq	.L_skip
    movs	r4, #4
.L_skip:
    sub	r0, r3, #2
    sub	r1, r2, #2
    movs	r2, #1
    add	r3, r4, #0
    bl	InitTextCanvasClip
    ldr	r5, =TextState
    movs	r1, #1
    ldrb	r0, [r5, #16]
    orr	r0, r1
    strb	r0, [r5, #16]
    add	r0, r7, #0
    and	r0, r1
    lsl	r0, r0, #1
    movs	r1, #3
    neg	r1, r1
    ldrb	r2, [r5, #8]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r5, #8]
    lsl	r2, r4, #2
    movs	r0, #125
    neg	r0, r0
    ldrb	r3, [r5, #15]
    and	r0, r3
    orr	r0, r2
    strb	r0, [r5, #15]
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
    str	r0, [r5, #4]
    ldrh	r2, [r5, #10]
    lsl	r1, r2, #20
    lsr	r1, r1, #22
    sub	r1, #1
    ldr	r0, =0x000003FF
    add	r6, r0, #0
    and	r1, r6
    lsl	r1, r1, #2
    ldr	r4, =0xFFFFF003
    add	r0, r4, #0
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #10]
    lsl	r0, r7, #24
    movs	r2, #224
    lsl	r2, r2, #11
    orr	r2, r0
    lsr	r2, r2, #16
    movs	r0, #0
    movs	r1, #0
    mov	r3, r8
    bl	MeasureText
    add	r1, r0, #0
    ldrh	r2, [r5, #10]
    lsl	r0, r2, #20
    lsr	r0, r0, #22
    add	r0, #1
    and	r0, r6
    lsl	r0, r0, #2
    and	r4, r2
    orr	r4, r0
    strh	r4, [r5, #10]
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    add	r0, #8
    asr	r0, r0, #3
    lsr	r1, r1, #16
    add	r1, #8
    asr	r1, r1, #3
    add	r0, #2
    add	r1, #2
    lsl	r1, r1, #16
    orr	r0, r1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
