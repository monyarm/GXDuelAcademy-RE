.file "_F_080BB4F4.S"
.thumb
F_080BB4F4:
    push	{r4, r5, lr}
    movs	r5, #0
    ldr	r2, =CardListQueue
    movs	r0, #2
    ldrb	r1, [r2, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    bl	F_080B5AA0
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    ldr	r4, =Tutorial
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    bl	F_080BACC0
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldrh	r0, [r2, #0]
    lsl	r1, r0, #21
    ldr	r0, [r2, #0]
    lsl	r0, r0, #13
    lsr	r1, r1, #24
    lsr	r0, r0, #24
    cmp	r1, r0
    bne	.L_skip_4
    bl	F_080BB228
.L_skip_4:
    bl	RunDeckListCommands
    lsl	r0, r0, #16
    lsr	r5, r0, #16
.L_skip_3:
    bl	RunListNameDrawing
    bl	F_080B002C
    bl	DuelUiWithCardDisplay
    bl	DrawCardListSprites
    add	r0, r5, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
