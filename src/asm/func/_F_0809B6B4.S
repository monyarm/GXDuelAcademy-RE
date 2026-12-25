.file "_F_0809B6B4.S"
.thumb
F_0809B6B4:
    push	{r4, r5, r6, r7, lr}
    movs	r0, #0
    mov	ip, r0
    movs	r7, #0
    movs	r6, #4
    ldr	r2, =LinkState
    ldr	r3, =0x0000042C
    add	r1, r2, r3
    add	r0, r6, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    add	r4, r2, #0
    cmp	r0, #0
    beq	.L_skip
    movs	r6, #6
.L_skip:
    ldr	r3, =DuelSettings
    ldrb	r5, [r3, #0]
    cmp	r5, #3
    bls	.L_skip_2
    ldrb	r2, [r3, #1]
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r0, r1, #30
    add	r0, #1
    add	r5, r2, #0
    mul	r5, r0
    mov	ip, r5
    lsr	r1, r1, #30
    add	r1, #1
    add	r0, r2, #0
    mul	r0, r1
    lsl	r7, r0, #2
.L_skip_2:
    ldrb	r0, [r3, #0]
    cmp	r0, #1
    bgt	.L_skip_3
    cmp	r0, #0
    blt	.L_skip_3
    add	r5, r6, #0
    b	.L_skip_4
    .ltorg
.L_skip_3:
    ldr	r0, =0x0000042C
    add	r1, r4, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    movs	r5, #4
    cmp	r0, #0
    bne	.L_skip_4
    movs	r5, #6
.L_skip_4:
    ldr	r4, =DuelFieldState + 0x38
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #18]
    and	r0, r1
    orr	r0, r6
    strb	r0, [r4, #18]
    mov	r0, ip
    bl	DrawQuestionTitleBar
    ldr	r1, =DuelSettings
    movs	r0, #1
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_5
    movs	r0, #0
    ldrb	r1, [r1, #0]
    cmp	r1, #1
    bls	.L_skip_6
    add	r0, r5, #0
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    add	r0, r6, #0
.L_skip_6:
    movs	r1, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #18]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r4, #18]
    movs	r2, #164
    lsl	r2, r2, #2
    add	r0, r7, #0
    movs	r1, #48
    bl	DrawChoiceFromLeft
    ldr	r3, =DuelFieldState + 0x38
    ldr	r2, =DuelSettings
    movs	r0, #1
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    add	r1, r6, #0
    b	.L_skip_8
    .ltorg
.L_skip_7:
    movs	r1, #0
    ldrb	r2, [r2, #0]
    cmp	r2, #1
    bls	.L_skip_8
    add	r1, r5, #0
.L_skip_8:
    movs	r0, #15
    and	r0, r1
    movs	r4, #16
    neg	r4, r4
    add	r1, r4, #0
    ldrb	r2, [r3, #18]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r3, #18]
    movs	r2, #180
    lsl	r2, r2, #2
    add	r0, r7, #0
    movs	r1, #112
    bl	DrawChoiceFromRight
    ldr	r1, =DuelSettings
    ldrb	r3, [r1, #0]
    cmp	r3, #3
    bhi	.L_return
    ldr	r2, =DuelFieldState + 0x4C
    add	r0, r4, #0
    ldrb	r5, [r2, #18]
    and	r0, r5
    strb	r0, [r2, #18]
    movs	r0, #1
    ldrb	r1, [r1, #2]
    and	r0, r1
    ldr	r1, =0x00700030
    cmp	r0, #0
    bne	.L_skip_9
    ldr	r1, =0x00300030
.L_skip_9:
    add	r0, r2, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
