.file "_F_080DA8FC.S"
.thumb
F_080DA8FC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r0, =UnkRam_02019E60
    ldrb	r1, [r0, #3]
    add	r5, r0, #0
    cmp	r1, #4
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r1, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case:
    ldr	r6, =TextState
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r6, #8]
    and	r0, r1
    strb	r0, [r6, #8]
    ldr	r1, =font_desc_glyphs
    mov	sl, r1
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r0, sl
    ldr	r0, [r0, #0]
    str	r0, [r6, #4]
    movs	r0, #30
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r0, =credits_opening
    mov	r8, r0
    ldr	r0, [r0, #0]
    bl	GetTextWidth
    add	r7, r0, #0
    movs	r5, #240
    sub	r0, r5, r7
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r7, r0, #1
    ldr	r2, =0x0000200E
    mov	r1, r8
    ldr	r3, [r1, #0]
    add	r0, r7, #0
    movs	r1, #2
    bl	DrawText
    mov	r0, r8
    ldr	r3, [r0, #0]
    add	r0, r7, #0
    movs	r1, #2
    movs	r2, #6
    bl	DrawText
    ldr	r4, =UnkRam_02019E60
    ldrb	r1, [r4, #10]
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, #1
    lsl	r0, r0, #5
    ldr	r1, =VRAM + 0x8000
    mov	r9, r1
    add	r0, r9
    movs	r1, #0
    bl	CopyTextToBg
    ldrb	r0, [r4, #10]
    add	r0, #1
    strb	r0, [r4, #10]
    movs	r0, #2
    ldrb	r1, [r6, #8]
    orr	r0, r1
    strb	r0, [r6, #8]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, sl
    ldr	r0, [r1, #0]
    str	r0, [r6, #4]
    movs	r0, #30
    movs	r1, #2
    bl	InitTextCanvas
    mov	r1, r8
    ldr	r0, [r1, #4]
    bl	GetTextWidth
    add	r7, r0, #0
    sub	r5, r5, r7
    lsr	r0, r5, #31
    add	r5, r5, r0
    asr	r7, r5, #1
    ldr	r2, =0x0000200F
    mov	r0, r8
    ldr	r3, [r0, #4]
    add	r0, r7, #0
    movs	r1, #2
    bl	DrawText
    mov	r1, r8
    ldr	r3, [r1, #4]
    add	r0, r7, #0
    movs	r1, #2
    movs	r2, #7
    bl	DrawText
    ldrb	r1, [r4, #10]
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, #1
    lsl	r0, r0, #5
    add	r0, r9
    movs	r1, #0
    bl	CopyTextToBg
    ldrb	r0, [r4, #10]
    add	r0, #1
    strb	r0, [r4, #10]
    bl	F_080DA820
    ldrb	r0, [r4, #3]
    add	r0, #1
    strb	r0, [r4, #3]
.L_loop:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_case_2:
    ldrh	r1, [r5, #14]
    add	r1, #1
    strh	r1, [r5, #14]
    ldr	r4, =REG_BLDALPHA
    lsl	r1, r1, #16
    lsr	r3, r1, #16
    lsr	r1, r1, #17
    lsl	r2, r1, #24
    lsr	r2, r2, #24
    movs	r0, #16
    sub	r0, r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r2, r0
    strh	r2, [r4, #0]
    cmp	r3, #31
    bls	.L_loop
    movs	r0, #0
    strh	r0, [r5, #14]
    ldrb	r0, [r5, #3]
    add	r0, #1
    strb	r0, [r5, #3]
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldrh	r0, [r5, #14]
    add	r1, r0, #1
    strh	r1, [r5, #14]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #191
    bls	.L_loop
    movs	r0, #0
    strh	r0, [r5, #14]
    ldrb	r0, [r5, #3]
    add	r0, #1
    strb	r0, [r5, #3]
    b	.L_loop
.L_case_4:
    ldrh	r1, [r5, #14]
    add	r1, #1
    strh	r1, [r5, #14]
    ldr	r3, =REG_BLDALPHA
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    lsr	r1, r1, #17
    movs	r0, #16
    sub	r0, r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r0, r1
    strh	r0, [r3, #0]
    cmp	r2, #31
    bls	.L_loop
    movs	r0, #0
    strh	r0, [r5, #14]
    ldrb	r0, [r5, #3]
    add	r0, #1
    strb	r0, [r5, #3]
    b	.L_loop
    .ltorg
.L_case_5:
    ldrh	r0, [r5, #14]
    add	r1, r0, #1
    strh	r1, [r5, #14]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #95
    bls	.L_loop
    movs	r0, #0
    strh	r0, [r5, #14]
    ldrb	r0, [r5, #3]
    add	r0, #1
    strb	r0, [r5, #3]
    b	.L_loop
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
