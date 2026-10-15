.file "_F_080861A8.S"
.thumb
    push	{lr}
    ldr	r1, =CardListParams
    ldrh	r2, [r1, #8]
    lsl	r0, r2, #20
    lsr	r0, r0, #20
    cmp	r0, #7
    beq	.L_skip
    cmp	r0, #7
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_return
    b	.L_skip_3
    .ltorg
.L_skip_2:
    cmp	r0, #9
    bgt	.L_skip_3
    b	.L_return
.L_skip:
    bl	F_08088760
    b	.L_return
.L_skip_3:
    ldr	r0, =0x000007FE
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_return
    bl	F_08088B58
.L_return:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
