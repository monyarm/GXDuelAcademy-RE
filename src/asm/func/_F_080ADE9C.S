.file "_F_080ADE9C.S"
.thumb
F_080ADE9C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r4, r3, #0
    lsl	r0, r0, #16
    lsl	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r9, r2
    lsr	r6, r0, #16
    lsr	r1, r1, #16
    mov	r8, r1
    b	.L_skip
.L_loop:
    lsl	r0, r0, #24
    cmp	r0, #0
    blt	.L_skip_2
    ldrb	r0, [r4, #0]
    b	.L_skip_3
.L_skip_2:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #8
    ldrb	r1, [r4, #1]
    orr	r0, r1
.L_skip_3:
    add	r7, r0, #0
    movs	r0, #0
    ldrsb	r0, [r4, r0]
    cmp	r0, #0
    blt	.L_skip_4
    bl	F_080DE6B8
    b	.L_skip_5
.L_skip_4:
    bl	GetSjisGlyphWidth
.L_skip_5:
    add	r1, r0, #0
    ldr	r0, =TextState
    ldrh	r0, [r0, #10]
    lsl	r0, r0, #20
    lsr	r0, r0, #22
    add	r5, r6, r1
    cmp	r5, r0
    bgt	.L_return
    movs	r0, #0
    ldrsb	r0, [r4, r0]
    cmp	r0, #0
    blt	.L_skip_6
    ldrb	r0, [r4, #0]
    add	r1, r6, #0
    mov	r2, r8
    mov	r3, r9
    bl	DrawAsciiGlyph
    add	r4, #1
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    add	r0, r7, #0
    add	r1, r6, #0
    mov	r2, r8
    mov	r3, r9
    bl	DrawSjisGlyph
    add	r4, #2
.L_skip_7:
    add	r6, r5, #0
.L_skip:
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_loop
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
