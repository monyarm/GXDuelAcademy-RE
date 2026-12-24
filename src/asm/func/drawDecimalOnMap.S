.file "drawDecimalOnMap.S"
.thumb
DrawDecimalOnMap:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    mov	r8, r2
    add	r4, r3, #0
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    lsl	r1, r1, #16
    ldr	r2, =font_desc_width
    ldr	r0, =TextState
    ldrb	r0, [r0, #8]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    add	r2, #8
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    mov	sl, r0
    lsl	r0, r1, #8
    lsr	r5, r0, #24
    lsr	r1, r1, #24
    movs	r0, #0
    str	r0, [sp, #0]
    cmp	r4, #0
    bge	.L_skip
    movs	r0, #1
    str	r0, [sp, #0]
    neg	r4, r4
.L_skip:
    lsl	r1, r1, #24
    mov	r9, r1
    lsr	r7, r1, #16
.L_loop:
    add	r0, r4, #0
    movs	r1, #10
    bl	__modsi3
    add	r3, r0, #0
    lsl	r1, r5, #24
    lsr	r1, r1, #24
    orr	r1, r7
    add	r3, #48
    add	r0, r6, #0
    mov	r2, r8
    bl	DrawAsciiGlyphOnMap
    mov	r0, sl
    sub	r5, r5, r0
    add	r0, r4, #0
    movs	r1, #10
    bl	__divsi3
    add	r4, r0, #0
    cmp	r4, #0
    bne	.L_loop
    ldr	r0, [sp, #0]
    cmp	r0, #0
    beq	.L_skip_2
    lsl	r1, r5, #24
    lsr	r1, r1, #8
    mov	r0, r9
    orr	r1, r0
    lsr	r1, r1, #16
    add	r0, r6, #0
    mov	r2, r8
    movs	r3, #45
    bl	DrawAsciiGlyphOnMap
.L_skip_2:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
