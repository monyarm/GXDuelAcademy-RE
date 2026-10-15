.file "_F_080E7640.S"
.thumb
    push	{r4, lr}
    add	r4, r0, #0
    movs	r0, #16
    movs	r1, #4
    bl	F_080DEE70
    ldr	r2, =TextState
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r2, #8]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r1, =font_desc_glyphs
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    ldr	r0, =debug_categories_table
    lsl	r4, r4, #2
    add	r4, r4, r0
    ldr	r3, [r4, #0]
    movs	r0, #0
    movs	r1, #0
    movs	r2, #7
    bl	F_080E03B8
    ldr	r0, =OBJ_VRAM + 0x3200
    movs	r1, #0
    bl	F_080E0EA4
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
