.file "_F_080A53C0.S"
.thumb
F_080A53C0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r6, r0, #0
    movs	r0, #158
    mov	r9, r0
    ldr	r2, =TextState
    movs	r1, #2
    ldrb	r3, [r2, #8]
    orr	r1, r3
    strb	r1, [r2, #8]
    movs	r0, #1
    ldrb	r3, [r2, #16]
    orr	r0, r3
    strb	r0, [r2, #16]
    ldr	r3, =font_desc_glyphs
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    add	r0, r6, #0
    movs	r1, #10
    bl	Div
    add	r7, r0, #0
    cmp	r7, #99
    bls	.L_skip
    movs	r7, #99
.L_skip:
    movs	r0, #2
    movs	r1, #2
    bl	InitTextCanvas
    cmp	r7, #0
    beq	.L_skip_2
    bl	F_080DE6B8
    add	r4, r0, #0
    add	r4, #1
    ldr	r2, =0x00002107
    add	r0, r4, #0
    movs	r1, #1
    add	r3, r7, #0
    bl	F_080E08DC
    ldr	r2, =0x00000109
    add	r0, r4, #0
    movs	r1, #1
    add	r3, r7, #0
    bl	F_080E08DC
.L_skip_2:
    mov	r1, r9
    lsl	r0, r1, #5
    ldr	r5, =OBJ_VRAM
    add	r0, r0, r5
    movs	r1, #0
    bl	CopyTextToObj
    movs	r3, #222
    mov	r9, r3
    add	r0, r6, #0
    movs	r1, #10
    bl	Mod
    add	r7, r0, #0
    movs	r0, #2
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r0, =0x00002107
    mov	r8, r0
    movs	r0, #1
    movs	r1, #1
    mov	r2, r8
    add	r3, r7, #0
    bl	F_080E08DC
    ldr	r6, =0x00000109
    movs	r0, #1
    movs	r1, #1
    add	r2, r6, #0
    add	r3, r7, #0
    bl	F_080E08DC
    mov	r1, r9
    lsl	r0, r1, #5
    add	r0, r0, r5
    movs	r1, #0
    bl	CopyTextToObj
    movs	r3, #64
    add	r9, r3
    movs	r0, #2
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r4, =str_points
    movs	r0, #1
    movs	r1, #1
    mov	r2, r8
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #1
    movs	r1, #1
    add	r2, r6, #0
    add	r3, r4, #0
    bl	DrawText
    mov	r1, r9
    lsl	r0, r1, #5
    add	r0, r0, r5
    movs	r1, #0
    bl	CopyTextToObj
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
