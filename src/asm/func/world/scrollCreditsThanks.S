.file "scrollCreditsThanks.S"
.thumb
ScrollCreditsThanks:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r2, =credits_roll1
    ldr	r1, =EndingScreen
    ldrb	r3, [r1, #4]
    lsl	r0, r3, #2
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    add	r4, r1, #0
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    add	r7, r0, #0
    ldrb	r1, [r4, #10]
    lsl	r0, r1, #2
    add	r0, r0, r7
    ldr	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldrh	r0, [r4, #14]
    movs	r1, #96
    bl	__umodsi3
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_5:
    movs	r0, #1
    ldrb	r3, [r4, #5]
    orr	r0, r3
    strb	r0, [r4, #5]
    movs	r0, #7
    mov	r8, r0
    ldrb	r0, [r4, #4]
    cmp	r0, #0
    bne	.L_skip_6
    movs	r1, #4
    mov	r8, r1
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldrb	r0, [r4, #10]
    cmp	r0, #0
    bne	.L_skip_7
    movs	r3, #5
    mov	r8, r3
.L_skip_7:
    ldr	r4, =TextState
    movs	r0, #2
    ldrb	r1, [r4, #8]
    orr	r0, r1
    strb	r0, [r4, #8]
    ldr	r2, =font_desc_glyphs
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, r1, r2
    ldr	r0, [r1, #0]
    str	r0, [r4, #4]
    movs	r0, #30
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r6, =EndingScreen
    ldrb	r3, [r6, #10]
    lsl	r0, r3, #2
    add	r0, r0, r7
    ldr	r0, [r0, #0]
    bl	GetTextWidth
    add	r5, r0, #0
    movs	r0, #240
    sub	r0, r0, r5
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r5, r0, #1
    add	r4, #44
    movs	r0, #1
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
    mov	r2, r8
    add	r2, #8
    movs	r3, #128
    lsl	r3, r3, #6
    add	r0, r3, #0
    orr	r2, r0
    ldrb	r1, [r6, #10]
    lsl	r0, r1, #2
    add	r0, r0, r7
    ldr	r3, [r0, #0]
    add	r0, r5, #0
    movs	r1, #2
    bl	DrawText
    ldrb	r3, [r6, #10]
    lsl	r0, r3, #2
    add	r0, r0, r7
    ldr	r3, [r0, #0]
    add	r0, r5, #0
    movs	r1, #2
    mov	r2, r8
    bl	DrawText
    movs	r5, #7
    add	r1, r5, #0
    ldrb	r0, [r6, #13]
    and	r1, r0
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, #1
    lsl	r0, r0, #5
    ldr	r1, =VRAM + 0x8000
    add	r0, r0, r1
    movs	r1, #0
    bl	CopyTextToBg
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r4, #0]
    and	r0, r3
    strb	r0, [r4, #0]
    ldrb	r1, [r6, #12]
    add	r2, r1, #0
    add	r2, #20
    add	r0, r2, #0
    asr	r0, r0, #5
    lsl	r0, r0, #5
    sub	r2, r2, r0
    add	r1, r5, #0
    ldrb	r0, [r6, #13]
    and	r1, r0
    add	r0, r2, #0
    movs	r2, #0
    bl	DrawEndingTextRow
    ldrb	r0, [r6, #10]
    add	r0, #1
    strb	r0, [r6, #10]
    ldrb	r0, [r6, #13]
    add	r0, #1
    strb	r0, [r6, #13]
    ldrb	r0, [r6, #12]
    add	r0, #3
    strb	r0, [r6, #12]
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldrb	r0, [r4, #4]
    cmp	r0, #0
    bne	.L_skip_9
    movs	r0, #2
    strb	r0, [r4, #16]
.L_skip_9:
    ldrb	r1, [r4, #16]
    cmp	r1, #1
    bls	.L_skip_10
    movs	r0, #0
    strb	r0, [r4, #10]
    strb	r0, [r4, #16]
    strb	r0, [r4, #3]
    ldrb	r0, [r4, #4]
    add	r0, #1
    strb	r0, [r4, #4]
    b	.L_skip_8
.L_skip_10:
    bl	ScrollInEmptyCreditsLine
    b	.L_skip_8
.L_skip_2:
    ldrb	r3, [r4, #16]
    cmp	r3, #7
    bls	.L_skip_11
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r4, #5]
    and	r0, r1
    strb	r0, [r4, #5]
    ldr	r0, =VRAM + 0xF800
    movs	r1, #128
    lsl	r1, r1, #4
    bl	FastClearMemory
    movs	r0, #0
    strb	r0, [r4, #12]
    strb	r0, [r4, #16]
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    bl	ScrollInEmptyCreditsLine
.L_skip_8:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
