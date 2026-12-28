.file "measureAsciiText.S"
.thumb
MeasureAsciiText:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    add	r5, r3, #0
    ldr	r3, =font_desc_height
    ldr	r4, =TextState
    ldrb	r6, [r4, #8]
    lsl	r2, r6, #30
    lsr	r2, r2, #31
    lsl	r2, r2, #2
    add	r3, #8
    add	r2, r2, r3
    ldr	r2, [r2, #0]
    mov	sl, r2
    add	r7, r0, #0
    mov	r8, r1
    mov	r9, r7
    movs	r3, #0
    movs	r0, #63
    ldrh	r1, [r4, #12]
    and	r0, r1
    strh	r0, [r4, #12]
    ldr	r0, =~TextState_bottom_MASK
    ldrh	r2, [r4, #14]
    and	r0, r2
    strh	r0, [r4, #14]
    ldrb	r0, [r5, #0]
    add	r2, r4, #0
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldrb	r0, [r5, #0]
    cmp	r0, #10
    beq	.L_skip_3
    cmp	r0, #10
    bgt	.L_skip_4
    cmp	r0, #9
    beq	.L_skip_5
    b	.L_skip_6
    .ltorg
.L_skip_4:
    cmp	r0, #13
    bne	.L_skip_6
.L_skip_3:
    mov	r7, r9
    ldrb	r6, [r2, #15]
    lsl	r0, r6, #25
    lsr	r0, r0, #27
    add	r0, sl
    add	r8, r0
.L_skip_5:
    add	r5, #1
.L_skip_6:
    movs	r0, #1
    ldrb	r1, [r2, #16]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    movs	r6, #0
    add	r0, r5, #0
    str	r2, [sp, #0]
    str	r3, [sp, #4]
    bl	GetAsciiWordLength
    add	r0, r7, r0
    ldr	r2, [sp, #0]
    ldrh	r2, [r2, #10]
    lsl	r1, r2, #20
    lsr	r1, r1, #22
    ldr	r3, [sp, #4]
    cmp	r0, r1
    ble	.L_skip_8
    cmp	r3, #63
    bhi	.L_skip_8
    movs	r6, #1
.L_skip_8:
    ldrb	r0, [r5, #0]
    bl	GetCharacterWidth
    add	r0, r7, r0
    ldr	r4, =TextState
    ldrh	r2, [r4, #10]
    lsl	r1, r2, #20
    lsr	r1, r1, #22
    cmp	r0, r1
    ble	.L_skip_9
    movs	r6, #1
.L_skip_9:
    add	r2, r4, #0
    cmp	r6, #0
    beq	.L_skip_7
    mov	r7, r9
    ldrb	r3, [r2, #15]
    lsl	r0, r3, #25
    lsr	r0, r0, #27
    add	r0, sl
    add	r8, r0
.L_skip_7:
    movs	r0, #2
    ldrb	r6, [r2, #16]
    and	r0, r6
    mov	r4, r8
    add	r4, sl
    cmp	r0, #0
    beq	.L_skip_10
    ldrb	r0, [r2, #11]
    lsr	r1, r0, #4
    movs	r0, #63
    ldrb	r3, [r2, #12]
    and	r0, r3
    lsl	r0, r0, #4
    orr	r0, r1
    cmp	r4, r0
    ble	.L_skip_10
    ldrh	r6, [r2, #14]
    lsl	r0, r6, #22
    b	.L_skip_11
    .ltorg
.L_skip_10:
    movs	r0, #1
    ldrb	r2, [r2, #16]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_12
    cmp	r7, r9
    bne	.L_skip_12
    ldrb	r0, [r5, #0]
    cmp	r0, #32
    bne	.L_skip_12
.L_loop:
    add	r5, #1
    ldrb	r1, [r5, #0]
    cmp	r1, #32
    beq	.L_loop
.L_skip_12:
    ldrb	r0, [r5, #0]
    bl	GetCharacterWidth
    ldr	r6, =TextState
    ldrh	r2, [r6, #12]
    lsr	r1, r2, #6
    add	r3, r7, r0
    cmp	r1, r3
    bge	.L_skip_13
    lsl	r1, r3, #6
    movs	r0, #63
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #12]
.L_skip_13:
    ldrh	r1, [r6, #14]
    lsl	r0, r1, #22
    lsr	r0, r0, #22
    cmp	r0, r4
    bge	.L_skip_14
    ldr	r2, =TextState_bottom_MASK
    add	r0, r2, #0
    and	r4, r0
    ldr	r2, =~TextState_bottom_MASK
    add	r0, r2, #0
    and	r0, r1
    orr	r0, r4
    strh	r0, [r6, #14]
.L_skip_14:
    add	r7, r3, #0
    ldrb	r3, [r5, #0]
    add	r5, #1
    ldrb	r0, [r5, #0]
    add	r2, r6, #0
    cmp	r0, #0
    beq	.L_skip_2
    b	.L_skip
.L_skip_2:
    ldrh	r3, [r2, #14]
    lsl	r0, r3, #22
.L_skip_11:
    ldrh	r2, [r2, #12]
    orr	r0, r2
    lsr	r0, r0, #6
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
