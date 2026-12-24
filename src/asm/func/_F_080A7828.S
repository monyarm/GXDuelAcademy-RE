.file "_F_080A7828.S"
.thumb
F_080A7828:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    movs	r7, #0
    movs	r2, #18
    ldrsh	r0, [r4, r2]
    cmp	r0, #0
    bge	.L_skip
    movs	r6, #2
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldrh	r1, [r4, #32]
    ldrh	r6, [r4, #34]
    eor	r1, r6
    neg	r0, r1
    orr	r0, r1
    lsr	r6, r0, #31
.L_skip_2:
    ldr	r1, =0x0000053E
    add	r0, r4, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #5
    bls	.L_skip_3
    b	.L_skip_4
.L_skip_3:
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
    .word .L_case_5
    .word .L_case_6
.L_case:
    add	r0, r6, #0
    bl	CreateExamPicture
    ldr	r2, =0x0000053E
    add	r1, r4, r2
    b	.L_skip_5
    .ltorg
.L_case_2:
    movs	r0, #90
    strh	r0, [r4, #8]
    bl	ShowExamPicture
    cmp	r6, #0
    bne	.L_skip_6
    ldr	r6, =0x00000545
    add	r0, r4, r6
    movs	r1, #16
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #2
    orr	r1, r2
    strb	r1, [r0, #0]
    movs	r0, #22
    bl	PlaySfx
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r6, =0x00000545
    add	r0, r4, r6
    movs	r1, #16
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #4
    orr	r1, r2
    strb	r1, [r0, #0]
    movs	r0, #23
    bl	PlaySfx
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldrh	r0, [r4, #8]
    sub	r0, #1
    strh	r0, [r4, #8]
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_8
    ldr	r0, =0x0000053E
    add	r1, r4, r0
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    bl	HideExamPicture
    ldr	r2, =0x0000053E
    add	r1, r4, r2
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    bl	FreeExamPicture
    b	.L_skip_7
.L_case_6:
    ldrb	r5, [r4, #22]
    ldrh	r0, [r4, #22]
    lsr	r3, r0, #8
    cmp	r6, #0
    bne	.L_skip_9
    ldrb	r1, [r4, #12]
    lsl	r0, r1, #1
    add	r1, r4, #0
    add	r1, #36
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    add	r5, #1
    ldr	r2, [r4, #24]
    movs	r6, #18
    ldrsh	r0, [r4, r6]
    cmp	r0, #1
    ble	.L_skip_10
    add	r0, r2, r0
    b	.L_skip_11
.L_skip_10:
    add	r0, r2, #1
.L_skip_11:
    str	r0, [r4, #24]
    ldr	r0, =SaveData
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r0, =0x00005B20
    add	r1, r1, r0
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_12
    .ltorg
.L_skip_9:
    add	r3, #1
.L_skip_12:
    lsl	r1, r5, #24
    lsr	r1, r1, #24
    lsl	r0, r3, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r4, #22]
    bl	F_080A7BF4
    bl	DrawExamPoints
.L_skip_7:
    ldr	r6, =0x0000053E
    add	r1, r4, r6
.L_skip_5:
    ldrh	r0, [r1, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r7, #1
.L_skip_8:
    ldr	r0, =0x00000544
    add	r1, r4, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_13
    bl	ScrollExamPicture
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    bl	ScrollExamPictureAround
.L_skip_14:
    movs	r0, #240
    ldrb	r1, [r4, #16]
    and	r0, r1
    cmp	r0, #32
    beq	.L_skip_15
    cmp	r0, #48
    bne	.L_skip_16
.L_skip_15:
    movs	r0, #0
    bl	AnimateChoiceFrame
    b	.L_skip_17
.L_skip_16:
    cmp	r0, #16
    bne	.L_skip_17
    bl	MoveExamPageArrows
    ldr	r2, =0x00000544
    add	r1, r4, r2
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_17
    bl	F_080A44FC
.L_skip_17:
    ldr	r6, =0x00000544
    add	r4, r4, r6
    movs	r0, #8
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_18
    bl	ExamDuelDisplayCardTextbox
    movs	r0, #9
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
.L_skip_18:
    bl	F_080A5AFC
    cmp	r0, #1
    bne	.L_skip_19
    movs	r0, #8
    ldrb	r6, [r4, #0]
    orr	r0, r6
    strb	r0, [r4, #0]
.L_skip_19:
    add	r0, r7, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
