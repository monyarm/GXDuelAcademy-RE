.file "_F_080E6F5C.S"
.thumb
F_080E6F5C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r6, r0, #0
    lsl	r6, r6, #16
    lsr	r6, r6, #16
    movs	r0, #32
    movs	r1, #6
    bl	InitTextCanvas
    ldr	r5, =TextState
    movs	r4, #2
    neg	r4, r4
    add	r0, r4, #0
    ldrb	r1, [r5, #8]
    and	r0, r1
    movs	r1, #2
    mov	r9, r1
    mov	r1, r9
    orr	r0, r1
    strb	r0, [r5, #8]
    ldr	r1, =font_desc_glyphs
    mov	sl, r1
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    add	r0, sl
    ldr	r0, [r0, #0]
    str	r0, [r5, #4]
    ldr	r0, =card_name_offsets_lookup
    lsl	r1, r6, #2
    mov	r8, r1
    add	r8, r0
    mov	r0, r8
    ldr	r3, [r0, #0]
    ldr	r7, =card_names
    add	r3, r3, r7
    movs	r0, #1
    movs	r1, #1
    movs	r2, #7
    bl	F_080E086C
    movs	r0, #1
    ldrb	r1, [r5, #8]
    orr	r0, r1
    mov	r1, r9
    orr	r0, r1
    strb	r0, [r5, #8]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, sl
    ldr	r0, [r1, #0]
    str	r0, [r5, #4]
    mov	r0, r8
    ldr	r3, [r0, #0]
    add	r3, r3, r7
    movs	r0, #2
    movs	r1, #18
    movs	r2, #7
    bl	DrawTitleText
    ldrb	r1, [r5, #8]
    and	r4, r1
    mov	r0, r9
    orr	r4, r0
    strb	r4, [r5, #8]
    lsl	r4, r4, #30
    lsr	r4, r4, #31
    lsl	r4, r4, #2
    add	r4, sl
    ldr	r0, [r4, #0]
    str	r0, [r5, #4]
    movs	r0, #48
    movs	r1, #32
    movs	r2, #7
    add	r3, r6, #0
    bl	DrawSjisNumber
    ldr	r0, =card_number_to_id
    lsl	r6, r6, #1
    add	r6, r6, r0
    ldrh	r3, [r6, #0]
    movs	r0, #112
    movs	r1, #32
    movs	r2, #7
    bl	DrawSjisNumber
    ldr	r0, =VRAM + 0x4200
    movs	r1, #9
    bl	CopyTextToBg
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
