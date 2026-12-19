.file "_F_080C0974.S"
.thumb
F_080C0974:
    push	{lr}
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    bl	F_080C195C
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_unk_1818_0
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
    .ltorg
