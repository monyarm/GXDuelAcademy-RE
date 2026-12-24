.file "_F_080A44FC.S"
.thumb
F_080A44FC:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r5, [r0, #0]
    ldr	r2, =0x000004C4
    add	r6, r5, r2
    ldr	r0, =0x000004C6
    add	r4, r5, r0
    movs	r1, #0
    ldrsh	r0, [r6, r1]
    cmp	r0, #0
    beq	.L_return
    add	r2, #122
    add	r7, r5, r2
    ldrh	r0, [r7, #0]
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_return
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_4
    b	.L_return
.L_skip_3:
    ldrh	r0, [r4, #0]
    sub	r0, #1
    strh	r0, [r4, #0]
    movs	r0, #0
    ldrsh	r1, [r6, r0]
    movs	r0, #0
    ldrsh	r2, [r4, r0]
    sub	r2, r1, r2
    lsl	r0, r2, #4
    sub	r0, r0, r2
    bl	Div
    add	r1, r0, #0
    lsl	r0, r1, #4
    movs	r1, #240
    and	r0, r1
    ldr	r1, =REG_MOSAIC
    strh	r0, [r1, #0]
    movs	r1, #0
    ldrsh	r0, [r4, r1]
    cmp	r0, #0
    bne	.L_return
    b	.L_skip_5
    .ltorg
.L_skip:
    ldrh	r0, [r5, #34]
    bl	Draw26x4Picture
    ldrh	r0, [r6, #0]
    strh	r0, [r4, #0]
.L_skip_5:
    ldrh	r0, [r7, #0]
    add	r0, #1
    strh	r0, [r7, #0]
    b	.L_return
.L_skip_4:
    bl	ShowExamChoiceTexts
    ldrh	r0, [r4, #0]
    sub	r0, #1
    strh	r0, [r4, #0]
    movs	r2, #0
    ldrsh	r1, [r4, r2]
    lsl	r0, r1, #4
    sub	r0, r0, r1
    movs	r2, #0
    ldrsh	r1, [r6, r2]
    bl	Div
    add	r1, r0, #0
    movs	r0, #15
    and	r1, r0
    ldr	r0, =REG_MOSAIC
    strh	r1, [r0, #0]
    movs	r1, #0
    ldrsh	r3, [r4, r1]
    cmp	r3, #0
    bne	.L_return
    strh	r3, [r0, #0]
    ldr	r2, =REG_BG2CNT
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFBF
    and	r0, r1
    strh	r0, [r2, #0]
    strh	r3, [r6, #0]
    strh	r3, [r4, #0]
    ldr	r2, =0x00000544
    add	r1, r5, r2
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    strh	r3, [r7, #0]
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
