.file "_F_0809ADCC.S"
.thumb
F_0809ADCC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    movs	r0, #0
    mov	r8, r0
    mov	sl, r0
    ldr	r1, =LinkState
    ldr	r2, =0x0000042C
    add	r1, r1, r2
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r4, r0, #24
    movs	r7, #6
    cmp	r4, #0
    bne	.L_skip
    movs	r7, #4
.L_skip:
    ldr	r3, =DuelSettings
    ldrb	r5, [r3, #0]
    cmp	r5, #1
    bls	.L_skip_2
    ldrb	r2, [r3, #1]
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r0, r1, #30
    add	r0, #1
    add	r5, r2, #0
    mul	r5, r0
    mov	r8, r5
    lsr	r1, r1, #30
    add	r1, #1
    add	r0, r2, #0
    mul	r0, r1
    lsl	r0, r0, #2
    mov	sl, r0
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
.L_skip_7:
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
    b	.L_skip_7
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
    orr	r7, r0
    strb	r7, [r4, #18]
    mov	r0, r8
    bl	DrawQuestionTitleBar
    ldr	r7, =DuelSettings
    ldrb	r2, [r7, #0]
    cmp	r2, #2
    bhi	.L_skip_9
    movs	r0, #1
    mov	r8, r0
    ldrb	r1, [r7, #2]
    and	r0, r1
    movs	r1, #0
    cmp	r0, #0
    bne	.L_skip_10
    add	r1, r5, #0
.L_skip_10:
    and	r1, r6
    mov	r0, r9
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
    ldrb	r7, [r7, #2]
    and	r0, r7
    movs	r1, #0
    cmp	r0, #0
    beq	.L_skip_11
    add	r1, r5, #0
.L_skip_11:
    add	r0, r6, #0
    and	r0, r1
    mov	r1, r9
    ldrb	r5, [r4, #18]
    and	r1, r5
    orr	r1, r0
    strb	r1, [r4, #18]
    movs	r2, #180
    lsl	r2, r2, #2
    mov	r0, sl
    movs	r1, #112
    bl	DrawChoiceFromRight
    b	.L_skip_12
    .ltorg
.L_skip_9:
    movs	r0, #48
    mov	r8, r0
    ldrb	r1, [r7, #2]
    and	r0, r1
    movs	r1, #0
    cmp	r0, #0
    bne	.L_skip_13
    add	r1, r5, #0
.L_skip_13:
    and	r1, r6
    mov	r0, r9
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
    ldrb	r1, [r7, #2]
    and	r0, r1
    movs	r1, #0
    cmp	r0, #16
    bne	.L_skip_14
    add	r1, r5, #0
.L_skip_14:
    and	r1, r6
    mov	r0, r9
    ldrb	r2, [r4, #18]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #18]
    movs	r2, #180
    lsl	r2, r2, #2
    mov	r0, sl
    movs	r1, #80
    bl	DrawChoiceFromRight
    mov	r0, r8
    ldrb	r7, [r7, #2]
    and	r0, r7
    movs	r1, #0
    cmp	r0, #32
    bne	.L_skip_15
    add	r1, r5, #0
.L_skip_15:
    add	r0, r6, #0
    and	r0, r1
    mov	r1, r9
    ldrb	r5, [r4, #18]
    and	r1, r5
    orr	r1, r0
    strb	r1, [r4, #18]
    movs	r2, #196
    lsl	r2, r2, #2
    mov	r0, sl
    movs	r1, #112
    bl	DrawChoiceFromLeft
.L_skip_12:
    ldr	r3, =DuelSettings
    ldrb	r0, [r3, #0]
    cmp	r0, #0
    bne	.L_return
    ldr	r1, =LinkState
    ldr	r0, =0x0000042C
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    ldr	r2, =DuelFieldState + 0x4C
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #18]
    and	r0, r1
    strb	r0, [r2, #18]
    movs	r0, #1
    ldrb	r3, [r3, #2]
    and	r0, r3
    ldr	r1, =0x00700030
    cmp	r0, #0
    bne	.L_skip_16
    ldr	r1, =0x00300030
.L_skip_16:
    add	r0, r2, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
