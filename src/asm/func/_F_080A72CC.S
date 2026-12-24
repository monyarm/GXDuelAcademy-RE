.file "_F_080A72CC.S"
.thumb
F_080A72CC:
    push	{r4, r5, r6, r7, lr}
    movs	r7, #0
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r5, [r0, #0]
    ldr	r0, =0x00000544
    add	r6, r5, r0
    ldrb	r1, [r6, #0]
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_23
    movs	r0, #64
    orr	r0, r1
    strb	r0, [r6, #0]
.L_skip_23:
    movs	r0, #15
    ldrb	r1, [r5, #16]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip_24
    ldr	r0, =0x0000053E
    add	r4, r5, r0
    ldrh	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip_25
    cmp	r0, #1
    beq	.L_skip_26
    b	.L_skip_27
    .ltorg
.L_skip_25:
    bl	DrawExamAnswers
    bl	F_080A5184
    b	.L_skip_28
.L_skip_26:
    bl	F_080A68C4
    bl	F_080A4F50
    strh	r7, [r5, #10]
    movs	r0, #2
    ldrb	r1, [r6, #0]
    orr	r0, r1
    b	.L_skip_29
.L_skip_24:
    cmp	r0, #2
    bne	.L_skip_27
    ldr	r0, =0x0000053E
    add	r4, r5, r0
    ldrh	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_skip_27
    bl	WriteExamQuestion
    bl	DrawExamQuestion
    bl	FillTileSquare
    strh	r7, [r5, #10]
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r6, #0]
    and	r0, r1
.L_skip_29:
    strb	r0, [r6, #0]
.L_skip_28:
    ldrh	r0, [r4, #0]
    add	r0, #1
    strh	r0, [r4, #0]
    b	.L_skip_30
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    movs	r7, #1
.L_skip_30:
    bl	DrawExamTimeBar
    add	r0, r7, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
