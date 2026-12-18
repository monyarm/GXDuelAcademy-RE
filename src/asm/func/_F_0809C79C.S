.file "_F_0809C79C.S"
.thumb
F_0809C79C:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    ldr	r6, =text_60
    add	r0, r6, #0
    bl	F_080DE72C
    movs	r0, #28
    movs	r1, #2
    bl	F_080DEE70
    ldr	r2, =TextState
    movs	r0, #1
    ldrb	r1, [r2, #16]
    orr	r0, r1
    strb	r0, [r2, #16]
    movs	r1, #2
    ldrb	r3, [r2, #8]
    orr	r1, r3
    strb	r1, [r2, #8]
    movs	r0, #125
    neg	r0, r0
    ldrb	r3, [r2, #15]
    and	r0, r3
    strb	r0, [r2, #15]
    ldr	r3, =font_desc_glyphs
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
.L_loop:
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    ldr	r2, =0x00002101
    movs	r0, #1
    movs	r1, #2
    add	r3, r6, #0
    bl	F_080E03B8
    ldr	r2, =0x00000107
    movs	r0, #1
    movs	r1, #2
    add	r3, r6, #0
    bl	F_080E03B8
    lsl	r4, r4, #5
    ldr	r0, =OBJ_VRAM
    add	r4, r4, r0
    add	r0, r4, #0
    movs	r1, #0
    bl	F_080E0EA4
    lsl	r5, r5, #5
    ldr	r1, =OBJ_PLTT
    add	r5, r5, r1
    ldr	r1, =ui_system_debug_font_pal
    add	r0, r5, #0
    movs	r2, #32
    bl	F_080E1CBC
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
