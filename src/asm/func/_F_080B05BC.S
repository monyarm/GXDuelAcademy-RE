.file "_F_080B05BC.S"
.thumb
F_080B05BC:
    push	{r4, lr}
    ldr	r4, =CardListScreen
    ldr	r0, =CardListScreen_unk_1804_0
    add	r1, r4, r0
    movs	r2, #1
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =CardListScreen_unk_1808_0
    add	r1, r4, r0
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    ldr	r1, =CardListScreen_unk_18DE_0
    add	r0, r4, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bhi	.L_return
    movs	r0, #0
    bl	RunTextBox
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_return
    ldr	r2, =CardListScreen_unk_18EE_0
    add	r1, r4, r2
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    bl	LoadDuelUiGraphics080ad728
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
