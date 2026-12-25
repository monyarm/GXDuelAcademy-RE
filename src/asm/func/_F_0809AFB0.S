.file "_F_0809AFB0.S"
.thumb
F_0809AFB0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    movs	r0, #0
    mov	sl, r0
    movs	r1, #0
    str	r1, [sp, #0]
    ldr	r1, =LinkState
    ldr	r2, =0x0000042C
    add	r1, r1, r2
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r4, r0, #24
    movs	r3, #6
    mov	r8, r3
    cmp	r4, #0
    bne	.L_skip
    movs	r5, #4
    mov	r8, r5
.L_skip:
    ldr	r3, =DuelSettings
    ldrb	r0, [r3, #0]
    cmp	r0, #1
    bls	.L_skip_2
    ldrb	r2, [r3, #1]
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r0, r1, #30
    add	r0, #1
    add	r5, r2, #0
    mul	r5, r0
    mov	sl, r5
    lsr	r1, r1, #30
    add	r1, #1
    add	r0, r2, #0
    mul	r0, r1
    lsl	r0, r0, #2
    str	r0, [sp, #0]
.L_skip_2:
    ldrb	r0, [r3, #0]
    cmp	r0, #1
    beq	.L_skip_3
    cmp	r0, #1
    bgt	.L_skip_4
    cmp	r0, #0
    beq	.L_skip_5
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r0, #2
    beq	.L_skip_7
    b	.L_skip_6
.L_skip_5:
    movs	r5, #0
    cmp	r4, #0
    bne	.L_skip_8
    movs	r5, #4
    b	.L_skip_8
.L_skip_3:
    movs	r5, #0
    ldrb	r3, [r3, #1]
    lsr	r0, r3, #2
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
    movs	r5, #4
    b	.L_skip_8
.L_skip_7:
    movs	r0, #64
    ldrb	r3, [r3, #2]
    and	r0, r3
    movs	r1, #0
    cmp	r0, #0
    bne	.L_skip_9
    movs	r1, #4
.L_skip_9:
    add	r5, r1, #0
    b	.L_skip_8
.L_skip_6:
    movs	r5, #0
.L_skip_8:
    ldr	r4, =DuelFieldState + 0x38
    movs	r6, #15
    movs	r0, #16
    neg	r0, r0
    mov	r9, r0
    ldrb	r1, [r4, #18]
    and	r0, r1
    mov	r2, r8
    orr	r0, r2
    strb	r0, [r4, #18]
    mov	r0, sl
    bl	DrawQuestionTitleBar
    ldr	r7, =DuelSettings
    ldrb	r3, [r7, #0]
    cmp	r3, #2
    bhi	.L_skip_10
    movs	r0, #48
    mov	r8, r0
    ldrb	r1, [r7, #2]
    and	r0, r1
    movs	r1, #0
    cmp	r0, #0
    bne	.L_skip_11
    add	r1, r5, #0
.L_skip_11:
    and	r1, r6
    mov	r0, r9
    ldrb	r2, [r4, #18]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #18]
    movs	r2, #164
    lsl	r2, r2, #2
    ldr	r0, [sp, #0]
    movs	r1, #48
    bl	DrawChoiceFromLeft
    mov	r0, r8
    ldrb	r3, [r7, #2]
    and	r0, r3
    movs	r1, #0
    cmp	r0, #16
    bne	.L_skip_12
    add	r1, r5, #0
.L_skip_12:
    and	r1, r6
    mov	r0, r9
    ldrb	r2, [r4, #18]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #18]
    movs	r2, #180
    lsl	r2, r2, #2
    ldr	r0, [sp, #0]
    movs	r1, #80
    bl	DrawChoiceFromRight
    mov	r0, r8
    ldrb	r7, [r7, #2]
    and	r0, r7
    movs	r1, #0
    cmp	r0, #32
    bne	.L_skip_13
    add	r1, r5, #0
.L_skip_13:
    add	r0, r6, #0
    and	r0, r1
    mov	r1, r9
    ldrb	r3, [r4, #18]
    and	r1, r3
    orr	r1, r0
    strb	r1, [r4, #18]
    movs	r2, #196
    lsl	r2, r2, #2
    ldr	r0, [sp, #0]
    movs	r1, #112
    bl	DrawChoiceFromLeft
    b	.L_skip_14
    .ltorg
.L_skip_10:
    movs	r3, #48
    movs	r0, #112
    str	r0, [sp, #4]
    mov	r1, r8
    cmp	r1, #4
    bne	.L_skip_15
    movs	r0, #64
    ldrb	r7, [r7, #2]
    and	r0, r7
    cmp	r0, #0
    bne	.L_skip_15
    mov	r0, sl
    bl	DrawTurnOrderBox
    movs	r3, #40
    movs	r2, #88
    str	r2, [sp, #4]
.L_skip_15:
    ldr	r4, =DuelFieldState + 0x38
    ldr	r7, =DuelSettings
    movs	r0, #1
    mov	r8, r0
    ldrb	r1, [r7, #2]
    and	r0, r1
    movs	r1, #0
    cmp	r0, #0
    bne	.L_skip_16
    add	r1, r5, #0
.L_skip_16:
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
    ldr	r0, [sp, #0]
    add	r1, r3, #0
    bl	DrawChoiceFromLeft
    mov	r0, r8
    ldrb	r7, [r7, #2]
    and	r0, r7
    movs	r1, #0
    cmp	r0, #0
    beq	.L_skip_17
    add	r1, r5, #0
.L_skip_17:
    mov	r0, r9
    and	r0, r1
    add	r1, r6, #0
    ldrb	r3, [r4, #18]
    and	r1, r3
    orr	r1, r0
    strb	r1, [r4, #18]
    movs	r2, #180
    lsl	r2, r2, #2
    ldr	r0, [sp, #0]
    ldr	r1, [sp, #4]
    bl	DrawChoiceFromRight
.L_skip_14:
    ldr	r2, =DuelSettings
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    bne	.L_skip_18
    ldr	r1, =LinkState
    ldr	r5, =0x0000042C
    add	r1, r1, r5
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_18
    ldr	r0, =DuelFieldState + 0x4C
    movs	r1, #16
    neg	r1, r1
    ldrb	r3, [r0, #18]
    and	r1, r3
    strb	r1, [r0, #18]
    ldr	r1, [r2, #0]
    lsl	r1, r1, #10
    lsr	r1, r1, #30
    lsl	r1, r1, #21
    movs	r5, #192
    lsl	r5, r5, #14
    add	r1, r1, r5
    movs	r2, #48
    orr	r1, r2
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
.L_skip_18:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
