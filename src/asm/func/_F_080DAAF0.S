.file "_F_080DAAF0.S"
.thumb
F_080DAAF0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r1, =credits_roll0
    ldr	r2, =UnkRam_02019E60
    ldrb	r3, [r2, #4]
    lsl	r0, r3, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	r8, r2
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    add	r7, r0, #0
    ldrb	r0, [r2, #3]
    cmp	r0, #4
    bls	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    lsl	r0, r0, #2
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
    ldr	r0, =VRAM + 0xF800
    movs	r1, #128
    lsl	r1, r1, #4
    bl	FastClearMemory
    ldr	r1, =UnkRam_02019E60
    ldrb	r2, [r1, #10]
    lsl	r0, r2, #2
    add	r0, r0, r7
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_5
    add	r5, r1, #0
    ldr	r3, =TextState
    mov	r8, r3
    ldr	r0, =font_desc_glyphs
    mov	r9, r0
.L_loop:
    movs	r6, #7
    ldrb	r0, [r5, #10]
    cmp	r0, #0
    bne	.L_skip_6
    movs	r6, #6
.L_skip_6:
    ldrb	r0, [r5, #4]
    cmp	r0, #0
    bne	.L_skip_7
    movs	r6, #4
.L_skip_7:
    movs	r0, #2
    mov	r1, r8
    ldrb	r1, [r1, #8]
    orr	r0, r1
    mov	r2, r8
    strb	r0, [r2, #8]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, r9
    ldr	r0, [r1, #0]
    str	r0, [r2, #4]
    movs	r0, #30
    movs	r1, #2
    bl	InitTextCanvas
    ldrb	r3, [r5, #10]
    lsl	r0, r3, #2
    add	r0, r0, r7
    ldr	r0, [r0, #0]
    bl	GetTextWidth
    add	r4, r0, #0
    movs	r0, #240
    sub	r0, r0, r4
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r4, r0, #1
    add	r2, r6, #0
    add	r2, #8
    movs	r1, #128
    lsl	r1, r1, #6
    add	r0, r1, #0
    orr	r2, r0
    ldrb	r3, [r5, #10]
    lsl	r0, r3, #2
    add	r0, r0, r7
    ldr	r3, [r0, #0]
    add	r0, r4, #0
    movs	r1, #2
    bl	DrawText
    ldrb	r1, [r5, #10]
    lsl	r0, r1, #2
    add	r0, r0, r7
    ldr	r3, [r0, #0]
    add	r0, r4, #0
    movs	r1, #2
    add	r2, r6, #0
    bl	DrawText
    ldrb	r2, [r5, #10]
    lsl	r0, r2, #4
    sub	r0, r0, r2
    lsl	r0, r0, #2
    add	r0, #1
    lsl	r0, r0, #5
    ldr	r3, =VRAM + 0x8000
    add	r0, r0, r3
    movs	r1, #0
    bl	CopyTextToBg
    ldrb	r1, [r5, #10]
    lsl	r0, r1, #2
    add	r0, r0, r7
    ldr	r0, [r0, #0]
    ldr	r1, =blank_string
    bl	F_080E22A0
    cmp	r0, #0
    bne	.L_skip_8
    ldrb	r0, [r5, #11]
    add	r0, #1
    strb	r0, [r5, #11]
.L_skip_8:
    ldrb	r0, [r5, #10]
    add	r0, #1
    strb	r0, [r5, #10]
    lsl	r0, r0, #2
    add	r0, r0, r7
    ldr	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_loop
.L_skip_5:
    ldr	r0, =UnkRam_02019E60
    ldrb	r2, [r0, #10]
    lsl	r1, r2, #1
    add	r1, r1, r2
    ldrb	r3, [r0, #11]
    sub	r4, r1, r3
    ldrb	r1, [r0, #4]
    mov	r8, r0
    cmp	r1, #0
    bne	.L_skip_9
    movs	r4, #1
.L_skip_9:
    movs	r0, #20
    sub	r0, r0, r4
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r4, r0, #1
    movs	r6, #0
    cmp	r6, r2
    bge	.L_skip_10
    add	r5, r7, #0
.L_loop_2:
    ldr	r0, [r5, #0]
    ldr	r1, =blank_string
    bl	F_080E22A0
    cmp	r0, #0
    beq	.L_skip_11
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #0
    bl	F_080DA7AC
    add	r4, #3
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    add	r4, #2
.L_skip_12:
    add	r5, #4
    add	r6, #1
    ldr	r0, =UnkRam_02019E60
    ldrb	r0, [r0, #10]
    cmp	r6, r0
    blt	.L_loop_2
.L_skip_10:
    mov	r1, r8
    ldrb	r0, [r1, #3]
    add	r0, #1
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    mov	r2, r8
    ldrh	r1, [r2, #14]
    add	r1, #1
    movs	r5, #0
    strh	r1, [r2, #14]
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
    bls	.L_skip_14
    mov	r3, r8
    strh	r5, [r3, #14]
    ldrb	r0, [r3, #3]
    add	r0, #1
    strb	r0, [r3, #3]
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    mov	r1, r8
    ldrh	r0, [r1, #14]
    add	r1, r0, #1
    mov	r2, r8
    strh	r1, [r2, #14]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #191
    bls	.L_skip_14
    movs	r0, #0
    strh	r0, [r2, #14]
    ldrb	r0, [r2, #3]
    add	r0, #1
    strb	r0, [r2, #3]
    b	.L_skip_14
.L_case_4:
    mov	r3, r8
    ldrh	r1, [r3, #14]
    add	r1, #1
    movs	r4, #0
    strh	r1, [r3, #14]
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
    bls	.L_skip_14
    mov	r0, r8
    strh	r4, [r0, #14]
    ldrb	r0, [r0, #3]
    add	r0, #1
    mov	r1, r8
.L_skip_13:
    strb	r0, [r1, #3]
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    mov	r2, r8
    ldrh	r0, [r2, #14]
    add	r1, r0, #1
    strh	r1, [r2, #14]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #95
    bls	.L_skip_14
    movs	r0, #0
    strh	r0, [r2, #14]
    ldrb	r0, [r2, #3]
    add	r0, #1
    strb	r0, [r2, #3]
    b	.L_skip_14
.L_skip_4:
    movs	r0, #0
    strb	r0, [r2, #10]
    strb	r0, [r2, #11]
    strb	r0, [r2, #3]
    ldrb	r0, [r2, #4]
    add	r0, #1
    strb	r0, [r2, #4]
.L_skip_14:
    movs	r0, #0
    b	.L_return
.L_skip_2:
    ldr	r0, =VRAM + 0xF800
    movs	r1, #128
    lsl	r1, r1, #4
    bl	FastClearMemory
    ldr	r1, =REG_BLDCNT
    movs	r0, #0
    strh	r0, [r1, #0]
    movs	r0, #1
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
