.file "_F_080A9CCC.S"
.thumb
F_080A9CCC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r5, =ScreenWork + 0x4
    movs	r7, #2
    movs	r0, #6
    mov	r8, r0
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    movs	r0, #9
    movs	r1, #3
    bl	InitTextCanvas
    movs	r6, #0
    b	.L_skip
    .ltorg
.L_loop:
    lsl	r0, r0, #24
    cmp	r0, #0
    blt	.L_skip_2
    ldrb	r0, [r5, #0]
    sub	r4, r7, #1
    add	r1, r4, #0
    mov	r2, r8
    add	r2, #1
    movs	r3, #15
    bl	DrawAsciiGlyph
    ldrb	r0, [r5, #0]
    add	r1, r4, #0
    mov	r2, r8
    movs	r3, #7
    bl	DrawAsciiGlyph
    add	r7, #8
    add	r5, #1
    b	.L_skip_3
.L_skip_2:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #8
    ldrb	r2, [r5, #1]
    orr	r0, r2
    add	r1, r7, #0
    mov	r2, r8
    add	r2, #1
    movs	r3, #15
    bl	DrawSjisGlyph
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #8
    ldrb	r2, [r5, #1]
    orr	r0, r2
    add	r1, r7, #0
    mov	r2, r8
    movs	r3, #7
    bl	DrawSjisGlyph
    add	r6, #1
    add	r7, #16
    add	r5, #2
.L_skip_3:
    add	r6, #1
    cmp	r6, #7
    bgt	.L_skip_4
.L_skip:
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    bne	.L_loop
.L_skip_4:
    ldr	r0, =VRAM + 0x8040
    movs	r1, #0
    bl	CopyTextToBg
    ldr	r1, =VRAM + 0x1816
    movs	r0, #2
    movs	r6, #0
.L_loop_3:
    add	r5, r6, #1
    add	r4, r1, #0
    add	r4, #64
    add	r2, r1, #0
    movs	r3, #8
.L_loop_2:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    strh	r1, [r2, #0]
    add	r2, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop_2
    add	r1, r4, #0
    add	r6, r5, #0
    cmp	r6, #2
    ble	.L_loop_3
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
