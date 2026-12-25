.file "_F_0809B590.S"
.thumb
F_0809B590:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    movs	r6, #0
    mov	sl, r6
    ldr	r0, =DuelSettings
    add	r3, r0, #0
    ldrb	r0, [r3, #0]
    cmp	r0, #2
    bls	.L_skip
    ldrb	r2, [r3, #1]
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r0, r1, #30
    add	r0, #1
    add	r6, r2, #0
    mul	r6, r0
    lsr	r1, r1, #30
    add	r1, #1
    add	r0, r2, #0
    mul	r0, r1
    lsl	r0, r0, #2
    mov	sl, r0
.L_skip:
    ldrb	r0, [r3, #0]
    cmp	r0, #0
    blt	.L_skip_2
    cmp	r0, #1
    ble	.L_skip_3
    cmp	r0, #2
    bne	.L_skip_2
    movs	r5, #0
    ldrb	r3, [r3, #1]
    lsr	r0, r3, #2
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
.L_skip_3:
    movs	r5, #6
    b	.L_skip_4
    .ltorg
.L_skip_2:
    movs	r0, #4
    ldrb	r3, [r3, #2]
    and	r0, r3
    movs	r1, #0
    cmp	r0, #0
    beq	.L_skip_5
    movs	r1, #6
.L_skip_5:
    add	r5, r1, #0
.L_skip_4:
    ldr	r4, =DuelFieldState + 0x38
    movs	r1, #15
    mov	r9, r1
    movs	r7, #16
    neg	r7, r7
    add	r0, r7, #0
    ldrb	r2, [r4, #18]
    and	r0, r2
    movs	r1, #6
    orr	r0, r1
    strb	r0, [r4, #18]
    add	r0, r6, #0
    bl	DrawQuestionTitleBar
    ldr	r6, =DuelSettings
    movs	r0, #1
    mov	r8, r0
    ldrb	r1, [r6, #2]
    and	r0, r1
    movs	r1, #0
    cmp	r0, #0
    bne	.L_skip_6
    add	r1, r5, #0
.L_skip_6:
    mov	r2, r9
    and	r1, r2
    add	r0, r7, #0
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
    ldrb	r1, [r6, #2]
    and	r0, r1
    movs	r1, #0
    cmp	r0, #0
    beq	.L_skip_7
    add	r1, r5, #0
.L_skip_7:
    mov	r0, r9
    and	r0, r1
    add	r1, r7, #0
    ldrb	r2, [r4, #18]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r4, #18]
    movs	r2, #180
    lsl	r2, r2, #2
    mov	r0, sl
    movs	r1, #112
    bl	DrawChoiceFromRight
    ldrb	r0, [r6, #0]
    cmp	r0, #2
    bhi	.L_return
    add	r2, r4, #0
    add	r2, #20
    add	r0, r7, #0
    ldrb	r1, [r2, #18]
    and	r0, r1
    strb	r0, [r2, #18]
    mov	r0, r8
    ldrb	r6, [r6, #2]
    and	r0, r6
    ldr	r1, =0x00700030
    cmp	r0, #0
    bne	.L_skip_8
    ldr	r1, =0x00300030
.L_skip_8:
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
