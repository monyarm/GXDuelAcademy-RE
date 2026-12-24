.file "prepareExamChoices.S"
.thumb
PrepareExamChoices:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    movs	r3, #0
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    ldr	r1, =exam_offset_table
    ldrh	r2, [r4, #30]
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =exam_data
    add	r7, r1, r0
    ldr	r0, =0x00000544
    add	r2, r4, r0
    ldrb	r1, [r2, #0]
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #64
    orr	r0, r1
    strb	r0, [r2, #0]
.L_skip:
    movs	r0, #240
    ldrb	r1, [r4, #16]
    and	r0, r1
    cmp	r0, #32
    bne	.L_skip_2
    movs	r0, #0
    movs	r2, #152
    lsl	r2, r2, #2
    add	r6, r4, r2
    ldrh	r1, [r6, #0]
    cmp	r1, #2
    bls	.L_skip_3
    movs	r0, #1
.L_skip_3:
    strh	r0, [r4, #34]
    str	r3, [sp, #0]
    bl	ExamDuelDisplayCardIcons
    movs	r5, #0
    ldr	r3, [sp, #0]
    ldrh	r6, [r6, #0]
    cmp	r3, r6
    bcs	.L_skip_4
.L_loop:
    lsl	r1, r5, #1
    movs	r2, #159
    lsl	r2, r2, #2
    add	r0, r4, r2
    add	r0, r0, r1
    movs	r3, #0
    ldrsh	r0, [r0, r3]
    bl	GetCardNameOrYesNoString
    lsl	r2, r5, #2
    movs	r3, #155
    lsl	r3, r3, #2
    add	r1, r4, r3
    add	r1, r1, r2
    str	r0, [r1, #0]
    add	r5, #1
    movs	r1, #152
    lsl	r1, r1, #2
    add	r0, r4, r1
    ldrh	r0, [r0, #0]
    cmp	r5, r0
    bcc	.L_loop
.L_skip_4:
    ldr	r3, =0x00000544
    add	r2, r4, r3
    movs	r0, #9
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #17
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #0]
    bl	ExamDuelDisplayCardTextbox
    b	.L_skip_5
    .ltorg
.L_skip_2:
    cmp	r0, #16
    bne	.L_skip_6
    strh	r3, [r4, #34]
    movs	r5, #0
    movs	r1, #152
    lsl	r1, r1, #2
    add	r0, r4, r1
    ldrh	r0, [r0, #0]
    cmp	r3, r0
    bcs	.L_skip_7
    movs	r2, #161
    lsl	r2, r2, #2
    add	r6, r4, r2
.L_loop_2:
    lsl	r0, r5, #1
    ldr	r3, =0x00000262
    add	r1, r4, r3
    add	r1, r1, r0
    ldrh	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_8
    ldrh	r0, [r7, #20]
    b	.L_skip_9
    .ltorg
.L_skip_8:
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #1
    add	r0, r0, r7
    ldrh	r0, [r0, #20]
.L_skip_9:
    add	r1, r0, r7
    add	r0, r7, #0
    add	r2, r6, #0
    movs	r3, #0
    bl	ReplaceCardnameInTemplate
    lsl	r0, r5, #2
    movs	r2, #155
    lsl	r2, r2, #2
    add	r1, r4, r2
    add	r1, r1, r0
    str	r6, [r1, #0]
    add	r6, #128
    add	r5, #1
    movs	r3, #152
    lsl	r3, r3, #2
    add	r0, r4, r3
    ldrh	r0, [r0, #0]
    cmp	r5, r0
    bcc	.L_loop_2
.L_skip_7:
    bl	LoadExamChoices
    ldrh	r0, [r4, #34]
    bl	Draw26x4Picture
    ldr	r0, =0x00000544
    add	r3, r4, r0
    movs	r2, #9
    neg	r2, r2
    add	r0, r2, #0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #17
    neg	r1, r1
    and	r0, r1
    add	r1, #12
    and	r0, r1
    and	r0, r2
    strb	r0, [r3, #0]
    b	.L_skip_10
    .ltorg
.L_skip_6:
    cmp	r0, #48
    bne	.L_skip_10
    movs	r1, #0
    movs	r2, #152
    lsl	r2, r2, #2
    add	r0, r4, r2
    ldrh	r2, [r0, #0]
    cmp	r2, #2
    bls	.L_skip_11
    movs	r1, #1
.L_skip_11:
    strh	r1, [r4, #34]
    movs	r5, #0
    ldrh	r0, [r0, #0]
    cmp	r3, r0
    bcs	.L_skip_12
    movs	r3, #161
    lsl	r3, r3, #2
    add	r6, r4, r3
.L_loop_3:
    lsl	r0, r5, #1
    ldr	r2, =0x00000262
    add	r1, r4, r2
    add	r1, r1, r0
    ldrh	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_13
    ldrh	r3, [r7, #20]
    add	r1, r3, r7
    b	.L_skip_14
    .ltorg
.L_skip_13:
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #1
    add	r0, r0, r7
    ldrh	r0, [r0, #20]
    add	r1, r0, r7
.L_skip_14:
    add	r0, r7, #0
    add	r2, r6, #0
    movs	r3, #0
    bl	ReplaceCardnameInTemplate
    lsl	r0, r5, #2
    movs	r2, #155
    lsl	r2, r2, #2
    add	r1, r4, r2
    add	r1, r1, r0
    str	r6, [r1, #0]
    add	r6, #128
    add	r5, #1
    movs	r3, #152
    lsl	r3, r3, #2
    add	r0, r4, r3
    ldrh	r0, [r0, #0]
    cmp	r5, r0
    bcc	.L_loop_3
.L_skip_12:
    bl	F_080A45E4
    ldr	r0, =0x00000544
    add	r2, r4, r0
    movs	r0, #9
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #17
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #0]
.L_skip_5:
    movs	r0, #0
    strh	r0, [r4, #8]
    ldr	r2, =0x0000053E
    add	r1, r4, r2
    ldrh	r0, [r1, #0]
    add	r0, #1
    strh	r0, [r1, #0]
.L_skip_10:
    movs	r0, #1
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
