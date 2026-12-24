.file "drawAsciiGlyph.S"
.thumb
DrawAsciiGlyph:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #24
    add	r7, r1, #0
    add	r6, r2, #0
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	r9, r0
    lsl	r3, r3, #16
    lsr	r2, r3, #24
    ldr	r1, =font_desc_height
    ldr	r0, =TextState
    mov	sl, r0
    ldrb	r4, [r0, #8]
    lsl	r0, r4, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    add	r1, #8
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    lsl	r3, r3, #8
    lsr	r3, r3, #24
    mov	r8, r3
    movs	r0, #0
    str	r0, [sp, #16]
    movs	r1, #128
    add	r0, r2, #0
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    neg	r0, r0
    lsr	r0, r0, #31
    str	r0, [sp, #4]
    movs	r0, #64
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    neg	r0, r0
    lsr	r0, r0, #31
    str	r0, [sp, #8]
    movs	r0, #32
    and	r2, r0
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    neg	r2, r2
    lsr	r2, r2, #31
    str	r2, [sp, #12]
    movs	r0, #240
    and	r0, r3
    mov	r4, sl
    cmp	r0, #0
    beq	.L_skip
    add	r0, r1, #0
    ldrb	r1, [r4, #15]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r2, #0
    str	r2, [sp, #12]
    movs	r0, #1
    str	r0, [sp, #16]
.L_skip:
    mov	r0, r9
    sub	r0, #32
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	r9, r0
    movs	r0, #1
    ldrb	r1, [r4, #8]
    orr	r0, r1
    strb	r0, [r4, #8]
    ldr	r3, =font_desc_glyphs
    lsl	r2, r0, #30
    lsr	r1, r2, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r1, [r1, #0]
    str	r1, [r4, #4]
    ldr	r0, =font_desc_width
    lsr	r2, r2, #31
    lsl	r2, r2, #2
    add	r0, #8
    add	r2, r2, r0
    ldr	r2, [r2, #0]
    str	r2, [sp, #0]
    mov	r0, r9
    mul	r0, r5
    lsl	r0, r0, #1
    add	r1, r1, r0
    mov	r9, r1
    ldr	r2, [sp, #8]
    cmp	r2, #0
    beq	.L_skip_2
    lsr	r0, r5, #2
    add	r7, r7, r0
.L_skip_2:
    movs	r4, #0
    mov	sl, r4
    cmp	r5, #0
    beq	.L_skip_3
    add	r4, r5, #0
.L_loop:
    mov	r0, r9
    ldrh	r5, [r0, #0]
    movs	r1, #2
    add	r9, r1
    movs	r0, #16
    ldr	r2, [sp, #0]
    sub	r0, r0, r2
    lsl	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
    ldr	r1, [sp, #4]
    cmp	r1, #0
    beq	.L_skip_4
    lsr	r0, r0, #17
    orr	r5, r0
.L_skip_4:
    ldr	r2, [sp, #12]
    cmp	r2, #0
    beq	.L_skip_5
    sub	r2, r6, #1
    add	r0, r5, #0
    add	r1, r7, #0
    mov	r3, r8
    bl	DrawGlyphRowOutline
    add	r0, r5, #0
    add	r1, r7, #0
    add	r2, r6, #0
    mov	r3, r8
    bl	DrawGlyphRowOutline
    add	r6, #1
    str	r6, [sp, #20]
    add	r0, r5, #0
    add	r1, r7, #0
    add	r2, r6, #0
    mov	r3, r8
    bl	DrawGlyphRowOutline
    ldr	r6, [sp, #20]
    b	.L_skip_6
    .ltorg
.L_skip_5:
    ldr	r0, [sp, #16]
    cmp	r0, #0
    beq	.L_skip_7
    add	r2, r6, #0
    add	r6, #1
    add	r0, r5, #0
    add	r1, r7, #0
    mov	r3, r8
    bl	DrawGlyphRowShadow
    b	.L_skip_6
.L_skip_7:
    add	r2, r6, #0
    add	r6, #1
    add	r0, r5, #0
    add	r1, r7, #0
    mov	r3, r8
    bl	DrawGlyphRow
.L_skip_6:
    ldr	r1, [sp, #8]
    cmp	r1, #0
    beq	.L_skip_8
    movs	r2, #1
    add	sl, r2
    movs	r0, #1
    mov	r5, sl
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_8
    sub	r7, #1
.L_skip_8:
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop
.L_skip_3:
    ldr	r0, [sp, #0]
    add	sp, #24
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
