.file "_F_0809B1E4.S"
.thumb
F_0809B1E4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    movs	r0, #0
    str	r0, [sp, #0]
    mov	sl, r0
    ldr	r1, =LinkState
    ldr	r2, =0x0000042C
    add	r1, r1, r2
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r3, r0, #24
    movs	r5, #6
    mov	r9, r5
    cmp	r3, #0
    bne	.L_skip
    movs	r0, #4
    mov	r9, r0
.L_skip:
    ldr	r4, =DuelSettings
    ldrb	r1, [r4, #0]
    cmp	r1, #3
    bls	.L_skip_2
    ldrb	r2, [r4, #1]
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r0, r1, #30
    add	r0, #1
    add	r5, r2, #0
    mul	r5, r0
    str	r5, [sp, #0]
    lsr	r1, r1, #30
    add	r1, #1
    add	r0, r2, #0
    mul	r0, r1
    lsl	r0, r0, #2
    mov	sl, r0
.L_skip_2:
    movs	r0, #64
    ldrb	r4, [r4, #2]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #0
    cmp	r3, #0
    bne	.L_skip_4
    movs	r0, #4
    b	.L_skip_4
    .ltorg
.L_skip_3:
    movs	r0, #0
    cmp	r3, #0
    beq	.L_skip_4
    movs	r0, #6
.L_skip_4:
    add	r7, r0, #0
    ldr	r0, =DuelSettings
    mov	r8, r0
    ldrb	r1, [r0, #0]
    cmp	r1, #4
    bls	.L_skip_5
    movs	r7, #0
.L_skip_5:
    ldr	r1, =DuelFieldState + 0x38
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r1, #18]
    and	r0, r2
    mov	r5, r9
    orr	r0, r5
    strb	r0, [r1, #18]
    ldr	r0, [sp, #0]
    bl	DrawQuestionTitleBar
    mov	r0, r8
    ldrb	r0, [r0, #0]
    cmp	r0, #3
    bhi	.L_skip_6
    cmp	r5, #4
    bne	.L_skip_6
    ldr	r0, =SysState
    movs	r1, #253
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r6, r0, #2
    movs	r0, #3
    and	r6, r0
    cmp	r6, #3
    bne	.L_skip_7
    movs	r6, #1
.L_skip_7:
    movs	r1, #1
    mov	r2, r8
    ldrh	r2, [r2, #2]
    and	r1, r2
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r1, r6, #0
    add	r1, #34
    add	r0, r0, r1
    movs	r4, #140
    lsl	r4, r4, #16
    orr	r0, r4
    movs	r5, #250
    lsl	r5, r5, #3
    movs	r1, #0
    add	r2, r5, #0
    bl	AddOamEntry
    movs	r1, #1
    mov	r0, r8
    ldrh	r0, [r0, #2]
    and	r1, r0
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    add	r1, r6, #0
    sub	r1, #78
    sub	r0, r0, r1
    orr	r0, r4
    movs	r3, #128
    lsl	r3, r3, #5
    movs	r1, #0
    add	r2, r5, #0
    bl	AddFlippedOamEntry
.L_skip_6:
    ldr	r5, =DuelSettings
    ldrb	r1, [r5, #0]
    cmp	r1, #4
    bhi	.L_skip_8
    movs	r3, #48
    movs	r4, #112
    mov	r2, r9
    cmp	r2, #4
    bne	.L_skip_9
    ldr	r0, [sp, #0]
    bl	DrawTurnOrderBox
    movs	r3, #40
    movs	r4, #88
.L_skip_9:
    ldr	r2, =DuelFieldState + 0x38
    movs	r1, #0
    ldrb	r0, [r5, #0]
    cmp	r0, #1
    bls	.L_skip_10
    movs	r0, #64
    ldrb	r5, [r5, #2]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_10
    mov	r1, r9
.L_skip_10:
    movs	r0, #15
    and	r0, r1
    movs	r1, #16
    neg	r1, r1
    ldrb	r5, [r2, #18]
    and	r1, r5
    orr	r1, r0
    strb	r1, [r2, #18]
    movs	r2, #164
    lsl	r2, r2, #2
    mov	r0, sl
    add	r1, r3, #0
    bl	DrawChoiceFromLeft
    ldr	r3, =DuelFieldState + 0x38
    ldr	r1, =DuelSettings
    movs	r2, #0
    ldrb	r0, [r1, #0]
    cmp	r0, #1
    bls	.L_skip_11
    movs	r0, #64
    ldrb	r1, [r1, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_11
    mov	r2, r9
.L_skip_11:
    movs	r0, #15
    and	r0, r2
    movs	r1, #16
    neg	r1, r1
    ldrb	r2, [r3, #18]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r3, #18]
    movs	r2, #180
    lsl	r2, r2, #2
    mov	r0, sl
    add	r1, r4, #0
    bl	DrawChoiceFromRight
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldrb	r1, [r5, #2]
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_13
    ldr	r4, =DuelFieldState + 0x38
    movs	r0, #48
    mov	r9, r0
    and	r0, r1
    movs	r1, #0
    cmp	r0, #0
    bne	.L_skip_14
    add	r1, r7, #0
.L_skip_14:
    movs	r2, #15
    mov	r8, r2
    mov	r0, r8
    and	r1, r0
    movs	r6, #16
    neg	r6, r6
    add	r0, r6, #0
    ldrb	r2, [r4, #18]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #18]
    movs	r2, #164
    lsl	r2, r2, #2
    mov	r0, sl
    movs	r1, #48
    bl	DrawChoiceFromLeft
    mov	r0, r9
    ldrb	r1, [r5, #2]
    and	r0, r1
    movs	r1, #0
    cmp	r0, #16
    bne	.L_skip_15
    add	r1, r7, #0
.L_skip_15:
    mov	r2, r8
    and	r1, r2
    add	r0, r6, #0
    ldrb	r2, [r4, #18]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #18]
    movs	r2, #180
    lsl	r2, r2, #2
    mov	r0, sl
    movs	r1, #80
    bl	DrawChoiceFromRight
    mov	r0, r9
    ldrb	r5, [r5, #2]
    and	r0, r5
    movs	r1, #0
    cmp	r0, #32
    bne	.L_skip_16
    add	r1, r7, #0
.L_skip_16:
    mov	r0, r8
    and	r0, r1
    add	r1, r6, #0
    ldrb	r5, [r4, #18]
    and	r1, r5
    orr	r1, r0
    strb	r1, [r4, #18]
    movs	r2, #196
    lsl	r2, r2, #2
    mov	r0, sl
    movs	r1, #112
    bl	DrawChoiceFromLeft
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r4, =DuelFieldState + 0x38
    movs	r0, #1
    mov	r8, r0
    and	r0, r1
    movs	r1, #0
    cmp	r0, #0
    beq	.L_skip_17
    add	r1, r7, #0
.L_skip_17:
    movs	r2, #15
    mov	r9, r2
    mov	r0, r9
    and	r1, r0
    movs	r6, #16
    neg	r6, r6
    add	r0, r6, #0
    ldrb	r2, [r4, #18]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #18]
    movs	r2, #164
    lsl	r2, r2, #2
    mov	r0, sl
    movs	r1, #48
    bl	DrawChoiceFromLeft
    mov	r0, r8
    ldrb	r5, [r5, #2]
    and	r0, r5
    movs	r1, #0
    cmp	r0, #0
    beq	.L_skip_18
    add	r1, r7, #0
.L_skip_18:
    mov	r0, r9
    and	r0, r1
    add	r1, r6, #0
    ldrb	r5, [r4, #18]
    and	r1, r5
    orr	r1, r0
    strb	r1, [r4, #18]
    movs	r2, #180
    lsl	r2, r2, #2
    mov	r0, sl
    movs	r1, #112
    bl	DrawChoiceFromRight
.L_skip_12:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
