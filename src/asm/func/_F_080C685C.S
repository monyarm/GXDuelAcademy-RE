.file "_F_080C685C.S"
.thumb
F_080C685C:
    push	{r4, lr}
    ldr	r4, =PdaScreen
    ldrh	r0, [r4, #18]
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    movs	r0, #224
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #3
    bl	FastClearMemory
    bl	F_080C46A4
    b	.L_skip_6
.L_skip:
    bl	ShowPdaScreen
.L_skip_6:
    ldrh	r0, [r4, #18]
    add	r0, #1
    strh	r0, [r4, #18]
    b	.L_skip_4
.L_skip_5:
    bl	F_080C4BDC
    movs	r0, #0
    strh	r0, [r4, #18]
    movs	r0, #1
    b	.L_return
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
