.file "drawTextBoxText.S"
.thumb
DrawTextBoxText:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    mov	r8, r0
    ldr	r0, =SysState
    movs	r1, #232
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r7, [r0, #0]
    movs	r2, #1
    mov	sl, r2
    mov	r4, r8
    cmp	r7, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r1, [r7, #20]
    lsr	r5, r1, #1
    and	r5, r2
    movs	r0, #2
    and	r1, r0
    mov	r9, r0
    cmp	r1, #0
    beq	.L_skip_3
    movs	r3, #4
    mov	r9, r3
.L_skip_3:
    ldr	r2, [r7, #24]
    cmp	r2, #0
    bne	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    ldrh	r0, [r7, #16]
    sub	r0, #2
    lsl	r6, r0, #10
    movs	r1, #0
    mov	r3, r8
    ldrb	r0, [r3, #0]
    add	r3, r0, #0
    lsl	r0, r5, #24
    str	r0, [sp, #0]
    cmp	r3, #0
    beq	.L_skip_5
.L_loop:
    ldrb	r0, [r4, #0]
    cmp	r0, #64
    bne	.L_skip_6
    add	r4, #2
    b	.L_skip_7
    .ltorg
.L_skip_6:
    add	r1, #1
    add	r4, #1
.L_skip_7:
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_loop
.L_skip_5:
    ldr	r0, =0x0000FFFE
    sub	r0, r0, r1
    cmp	r0, r6
    bcs	.L_skip_8
    movs	r1, #0
    mov	sl, r1
    b	.L_skip_9
    .ltorg
.L_skip_8:
    ldr	r4, =0x0000FFFE
    add	r0, r2, r4
    sub	r4, r0, r1
    mov	r1, r8
    add	r2, r4, #0
    cmp	r3, #0
    beq	.L_skip_10
.L_loop_2:
    ldrb	r0, [r1, #0]
    cmp	r0, #64
    bne	.L_skip_11
    ldrb	r0, [r1, #1]
    sub	r0, #48
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #9
    bhi	.L_skip_11
    add	r1, #2
    b	.L_skip_12
    .ltorg
.L_skip_11:
    ldrb	r0, [r1, #0]
    strb	r0, [r2, #0]
    add	r1, #1
    add	r2, #1
.L_skip_12:
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_loop_2
.L_skip_10:
    movs	r0, #0
    strb	r0, [r2, #0]
.L_skip_9:
    ldrh	r0, [r7, #14]
    sub	r0, #2
    ldrh	r1, [r7, #16]
    sub	r1, #2
    movs	r2, #1
    mov	r3, r9
    bl	InitTextCanvasClip
    ldr	r6, =TextState
    movs	r1, #1
    ldrb	r0, [r6, #16]
    orr	r0, r1
    strb	r0, [r6, #16]
    and	r5, r1
    lsl	r0, r5, #1
    movs	r1, #3
    neg	r1, r1
    ldrb	r2, [r6, #8]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r6, #8]
    mov	r3, r9
    lsl	r2, r3, #2
    movs	r0, #125
    neg	r0, r0
    ldrb	r3, [r6, #15]
    and	r0, r3
    orr	r0, r2
    strb	r0, [r6, #15]
    ldr	r2, =font_desc_glyphs
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    str	r0, [r6, #4]
    mov	r0, sl
    cmp	r0, #1
    bne	.L_skip_13
    ldr	r1, [sp, #0]
    lsr	r2, r1, #16
    movs	r0, #8
    orr	r2, r0
    movs	r0, #1
    movs	r1, #1
    add	r3, r4, #0
    bl	DrawText
.L_skip_13:
    ldrh	r2, [r6, #10]
    lsl	r1, r2, #20
    lsr	r1, r1, #22
    sub	r1, #1
    ldr	r3, =0x000003FF
    add	r5, r3, #0
    and	r1, r5
    lsl	r1, r1, #2
    ldr	r4, =0xFFFFF003
    add	r0, r4, #0
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #10]
    movs	r2, #224
    lsl	r2, r2, #11
    ldr	r0, [sp, #0]
    orr	r2, r0
    lsr	r2, r2, #16
    movs	r0, #0
    movs	r1, #0
    mov	r3, r8
    bl	DrawText
    ldrh	r1, [r6, #10]
    lsl	r0, r1, #20
    lsr	r0, r0, #22
    add	r0, #1
    and	r0, r5
    lsl	r0, r0, #2
    and	r4, r1
    orr	r4, r0
    strh	r4, [r6, #10]
    ldr	r0, [r7, #20]
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_14
    ldrb	r1, [r7, #3]
    lsr	r0, r1, #6
    lsl	r0, r0, #1
    ldr	r1, =REG_BG0CNT
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #12
    and	r0, r1
    lsl	r0, r0, #12
    ldrh	r7, [r7, #2]
    lsl	r1, r7, #18
    lsr	r1, r1, #13
    movs	r2, #192
    lsl	r2, r2, #19
    add	r1, r1, r2
    add	r0, r0, r1
    movs	r1, #0
    bl	DrawTextOnBg
    b	.L_skip_2
    .ltorg
.L_skip_14:
    ldrh	r7, [r7, #2]
    lsl	r0, r7, #18
    lsr	r0, r0, #13
    ldr	r2, =OBJ_VRAM + 0x420
    add	r0, r0, r2
    movs	r1, #0
    bl	DrawTextOnObj
.L_skip_2:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
