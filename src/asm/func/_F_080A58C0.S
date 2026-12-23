.file "_F_080A58C0.S"
.thumb
F_080A58C0:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    movs	r3, #0
    ldr	r2, [r6, #0]
    ldrb	r4, [r2, #0]
    lsl	r0, r4, #24
    cmp	r0, #0
    blt	.L_skip
    lsr	r0, r0, #24
    cmp	r0, #64
    bne	.L_skip_2
    add	r0, r2, #2
    b	.L_skip_3
.L_skip_2:
    ldrb	r0, [r2, #0]
    add	r4, r1, #1
    ldr	r3, =0x00002109
    add	r1, r4, #0
    movs	r2, #1
    bl	DrawAsciiGlyph
    ldr	r0, [r6, #0]
    ldrb	r0, [r0, #0]
    ldr	r3, =0x00000107
    add	r1, r4, #0
    movs	r2, #1
    bl	DrawAsciiGlyph
    add	r3, r0, #0
    ldr	r0, [r6, #0]
    add	r0, #1
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldrb	r0, [r2, #0]
    lsl	r4, r0, #8
    ldrb	r2, [r2, #1]
    orr	r4, r2
    add	r5, r1, #1
    ldr	r3, =0x00002109
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #1
    bl	DrawSjisGlyph
    ldr	r3, =0x00000107
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #1
    bl	DrawSjisGlyph
    add	r3, r0, #0
    ldr	r0, [r6, #0]
    add	r0, #2
.L_skip_3:
    str	r0, [r6, #0]
    add	r0, r3, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
