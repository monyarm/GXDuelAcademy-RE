.file "_F_080B9C80.S"
.thumb
F_080B9C80:
    push	{r4, r5, r6, lr}
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6}
    mov	r9, r0
    add	r0, r1, #0
    add	r1, r2, #0
    lsl	r6, r3, #16
    lsr	r6, r6, #16
    sub	r0, #2
    sub	r1, #2
    movs	r2, #1
    add	r3, r4, #0
    bl	InitTextCanvasClip
    ldr	r5, =TextState
    movs	r1, #1
    ldrb	r0, [r5, #16]
    orr	r0, r1
    strb	r0, [r5, #16]
    add	r0, r6, #0
    and	r0, r1
    lsl	r0, r0, #1
    movs	r1, #3
    neg	r1, r1
    ldrb	r2, [r5, #8]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r5, #8]
    movs	r0, #31
    and	r4, r0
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
    mov	r8, r0
    mov	r3, r8
    and	r1, r3
    lsl	r1, r1, #2
    ldr	r4, =0xFFFFF003
    add	r0, r4, #0
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #10]
    lsl	r6, r6, #24
    lsr	r6, r6, #16
    movs	r0, #0
    movs	r1, #0
    add	r2, r6, #0
    mov	r3, r9
    bl	MeasureText
    add	r1, r0, #0
    ldrh	r2, [r5, #10]
    lsl	r0, r2, #20
    lsr	r0, r0, #22
    add	r0, #1
    mov	r3, r8
    and	r0, r3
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
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
