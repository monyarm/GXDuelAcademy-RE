.file "_F_080A9C7C.S"
.thumb
F_080A9C7C:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    lsl	r2, r2, #16
    lsr	r5, r2, #16
    lsl	r3, r3, #16
    lsr	r6, r3, #16
    cmp	r0, #0
    beq	.L_skip
    add	r2, r6, #1
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r3, #15
    bl	DrawSjisGlyph
    add	r0, r4, #0
    add	r1, r5, #0
    add	r2, r6, #0
    movs	r3, #7
    bl	DrawSjisGlyph
    b	.L_return
.L_skip:
    lsl	r4, r4, #24
    lsr	r4, r4, #24
    add	r2, r6, #1
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r3, #15
    bl	DrawAsciiGlyph
    add	r0, r4, #0
    add	r1, r5, #0
    add	r2, r6, #0
    movs	r3, #7
    bl	DrawAsciiGlyph
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
