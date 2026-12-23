.file "drawOutlinedWrappedText.S"
.thumb
DrawOutlinedWrappedText:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    str	r0, [sp, #0]
    str	r2, [sp, #4]
    ldr	r4, [sp, #44]
    lsl	r3, r3, #16
    add	r5, r0, #0
    mov	r8, r1
    movs	r0, #15
    mov	sl, r0
    lsl	r0, r3, #8
    lsr	r0, r0, #24
    mov	r9, r0
    lsr	r3, r3, #24
    str	r3, [sp, #8]
    b	.L_skip
.L_loop:
    lsl	r1, r0, #24
    lsr	r0, r1, #24
    cmp	r0, #10
    bne	.L_skip_2
    ldr	r5, [sp, #0]
    ldr	r1, [sp, #8]
    add	r8, r1
    b	.L_skip_3
.L_skip_2:
    cmp	r0, #64
    bne	.L_skip_4
    ldrb	r0, [r4, #1]
    sub	r0, #48
    cmp	r0, #22
    bhi	.L_case_4
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_7
.L_case_5:
    movs	r2, #10
    b	.L_skip_5
.L_case_6:
    movs	r0, #5
    mov	sl, r0
    b	.L_skip_6
.L_case_3:
    movs	r1, #3
    mov	sl, r1
    b	.L_skip_6
.L_case_2:
    movs	r2, #8
    b	.L_skip_5
.L_case_7:
    movs	r0, #7
    mov	sl, r0
    b	.L_skip_6
.L_case:
    movs	r1, #1
    mov	sl, r1
    b	.L_skip_6
.L_case_4:
    movs	r2, #15
.L_skip_5:
    mov	sl, r2
    b	.L_skip_6
.L_skip_4:
    cmp	r1, #0
    bge	.L_skip_7
    ldrb	r0, [r4, #0]
    lsl	r6, r0, #8
    ldrb	r1, [r4, #1]
    orr	r6, r1
    ldrb	r2, [r4, #2]
    lsl	r1, r2, #8
    ldrb	r0, [r4, #3]
    orr	r1, r0
    mov	r2, r9
    lsl	r0, r2, #1
    add	r0, r5, r0
    ldr	r2, [sp, #4]
    lsl	r7, r2, #3
    cmp	r0, r7
    blt	.L_skip_8
    add	r0, r1, #0
    bl	IsLineStartForbidden
    cmp	r0, #0
    bne	.L_skip_9
    add	r0, r6, #0
    bl	IsLineEndForbidden
    cmp	r0, #0
    beq	.L_skip_8
.L_skip_9:
    ldr	r5, [sp, #0]
    ldr	r0, [sp, #8]
    add	r8, r0
.L_skip_8:
    mov	r1, r9
    add	r0, r5, r1
    cmp	r0, r7
    blt	.L_skip_10
    ldr	r5, [sp, #0]
    ldr	r2, [sp, #8]
    add	r8, r2
.L_skip_10:
    movs	r0, #32
    mov	r3, r9
    orr	r3, r0
    lsl	r3, r3, #8
    movs	r0, #11
    orr	r3, r0
    add	r0, r6, #0
    add	r1, r5, #0
    mov	r2, r8
    bl	DrawSjisGlyph
    mov	r0, r9
    lsl	r3, r0, #8
    mov	r1, sl
    orr	r3, r1
    add	r0, r6, #0
    add	r1, r5, #0
    mov	r2, r8
    bl	DrawSjisGlyph
    add	r5, r9
.L_skip_6:
    add	r4, #1
    b	.L_skip_3
.L_skip_7:
    add	r0, r4, #0
    bl	GetAsciiWordLength
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    add	r0, r5, r0
    ldr	r2, [sp, #4]
    lsl	r1, r2, #3
    cmp	r0, r1
    ble	.L_skip_11
    ldr	r5, [sp, #0]
    ldr	r0, [sp, #8]
    add	r8, r0
.L_skip_11:
    ldrb	r1, [r4, #0]
    cmp	r1, #32
    beq	.L_skip_12
    ldrb	r0, [r4, #0]
    movs	r1, #32
    mov	r3, r9
    orr	r3, r1
    lsl	r3, r3, #8
    movs	r1, #11
    orr	r3, r1
    add	r1, r5, #0
    mov	r2, r8
    bl	DrawAsciiGlyph
    ldrb	r0, [r4, #0]
    mov	r2, r9
    lsl	r3, r2, #8
    mov	r1, sl
    orr	r3, r1
    add	r1, r5, #0
    mov	r2, r8
    bl	DrawAsciiGlyph
    ldrb	r2, [r4, #0]
    cmp	r2, #32
    bne	.L_skip_13
.L_skip_12:
    ldr	r0, [sp, #0]
    cmp	r5, r0
    beq	.L_skip_3
.L_skip_13:
    mov	r1, r9
    lsr	r0, r1, #1
    add	r5, r5, r0
.L_skip_3:
    add	r4, #1
.L_skip:
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip_14
    b	.L_loop
.L_skip_14:
    ldr	r0, =DuelFieldState
    strb	r5, [r0, #27]
    mov	r0, r8
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
