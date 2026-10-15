.file "_F_08087BA8.S"
.thumb
    push	{lr}
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #8]
    lsl	r0, r0, #20
    lsr	r0, r0, #20
    cmp	r0, #7
    bne	.L_skip
    bl	F_08088850
    b	.L_skip_2
    .ltorg
.L_skip:
    cmp	r0, #7
    blt	.L_skip_3
    cmp	r0, #9
    bgt	.L_skip_3
    bl	F_08088AB4
    b	.L_skip_2
.L_skip_3:
    bl	F_08089524
.L_skip_2:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
