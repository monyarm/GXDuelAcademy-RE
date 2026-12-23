.file "_F_080E7048.S"
.thumb
F_080E7048:
    push	{r4, lr}
    movs	r0, #32
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r2, =TextState
    movs	r1, #2
    neg	r1, r1
    ldrb	r0, [r2, #8]
    and	r1, r0
    movs	r3, #2
    orr	r1, r3
    strb	r1, [r2, #8]
    ldr	r4, =font_desc_glyphs
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    movs	r0, #1
    orr	r1, r0
    orr	r1, r3
    strb	r1, [r2, #8]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    ldr	r3, =str_push_select_button
    movs	r0, #80
    movs	r1, #1
    movs	r2, #21
    bl	F_080E087C
    ldr	r0, =VRAM + 0x5A00
    movs	r1, #12
    bl	CopyTextToBg
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
