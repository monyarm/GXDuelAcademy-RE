.file "answerExamQuestion.S"
.thumb
AnswerExamQuestion:
    push	{r4, r5, r6, lr}
    ldr	r2, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r2, r1
    ldr	r5, [r0, #0]
    movs	r6, #0
    ldrh	r3, [r5, #18]
    sub	r3, #1
    strh	r3, [r5, #18]
    ldr	r0, =0x00000544
    add	r1, r5, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    lsl	r0, r3, #16
    cmp	r0, #0
    bge	.L_skip_2
    strh	r6, [r5, #18]
.L_skip_2:
    movs	r6, #1
.L_skip:
    movs	r1, #18
    ldrsh	r0, [r5, r1]
    cmp	r0, #0
    bge	.L_skip_3
    movs	r6, #1
    b	.L_skip_4
    .ltorg
.L_skip_3:
    movs	r1, #240
    ldrb	r2, [r5, #16]
    and	r1, r2
    cmp	r1, #32
    bne	.L_skip_5
    ldr	r0, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_6
    ldrh	r0, [r5, #34]
    cmp	r0, #0
    beq	.L_skip_6
    bl	DimExamChoice
    bl	FreeExamCardText
    ldrh	r0, [r5, #34]
    sub	r0, #1
    strh	r0, [r5, #34]
    ldrh	r0, [r5, #34]
    bl	MoveChoiceFrame
    movs	r0, #0
    bl	PlaySfx
.L_skip_6:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    ldrh	r1, [r5, #34]
    movs	r2, #152
    lsl	r2, r2, #2
    add	r0, r5, r2
    ldrh	r0, [r0, #0]
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_7
    add	r0, r1, #0
    bl	DimExamChoice
    bl	FreeExamCardText
    ldrh	r0, [r5, #34]
    add	r0, #1
    strh	r0, [r5, #34]
    ldrh	r0, [r5, #34]
    bl	MoveChoiceFrame
    movs	r0, #0
    bl	PlaySfx
.L_skip_7:
    movs	r0, #1
    bl	AnimateChoiceFrame
    b	.L_skip_4
    .ltorg
.L_skip_5:
    cmp	r1, #16
    bne	.L_skip_8
    ldr	r0, =0x00000544
    add	r1, r5, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_9
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    ldrh	r0, [r5, #34]
    cmp	r0, #0
    beq	.L_skip_10
    sub	r0, #1
    strh	r0, [r5, #34]
    bl	StartChoiceTextChange
    movs	r0, #27
    bl	PlaySfx
.L_skip_10:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    ldrh	r1, [r5, #34]
    movs	r2, #152
    lsl	r2, r2, #2
    add	r0, r5, r2
    ldrh	r0, [r0, #0]
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_11
    add	r0, r1, #1
    strh	r0, [r5, #34]
    bl	StartChoiceTextChange
    movs	r0, #27
    bl	PlaySfx
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    bl	F_080A44FC
.L_skip_11:
    bl	MoveExamPageArrows
    b	.L_skip_4
.L_skip_8:
    cmp	r1, #48
    bne	.L_skip_4
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_12
    ldrh	r0, [r5, #34]
    cmp	r0, #0
    beq	.L_skip_12
    sub	r0, #1
    strh	r0, [r5, #34]
    ldrh	r0, [r5, #34]
    bl	MoveChoiceFrame
    movs	r0, #0
    bl	PlaySfx
.L_skip_12:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_13
    ldrh	r1, [r5, #34]
    movs	r2, #152
    lsl	r2, r2, #2
    add	r0, r5, r2
    ldrh	r0, [r0, #0]
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_13
    add	r0, r1, #1
    strh	r0, [r5, #34]
    ldrh	r0, [r5, #34]
    bl	MoveChoiceFrame
    movs	r0, #0
    bl	PlaySfx
.L_skip_13:
    movs	r0, #0
    bl	AnimateChoiceFrame
    ldr	r0, =0x00000544
    add	r1, r5, r0
    movs	r0, #9
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip_4:
    ldr	r0, =0x00000544
    add	r4, r5, r0
    movs	r0, #8
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_14
    bl	ExamDuelDisplayCardTextbox
    movs	r0, #9
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
.L_skip_14:
    movs	r0, #2
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_15
    bl	ScrollExamPicture
    b	.L_skip_16
    .ltorg
.L_skip_15:
    bl	ScrollExamPictureAround
.L_skip_16:
    bl	F_080A5AFC
    cmp	r0, #1
    bne	.L_skip_17
    ldr	r0, =0x00000544
    add	r1, r5, r0
    movs	r0, #8
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_17:
    add	r0, r6, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
