.file "_F_080872C0.S"
.thumb
    push	{lr}
    ldr	r1, =CardListScreen
    ldr	r2, =0x00001818
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #27
    cmp	r0, #4
    beq	.L_skip
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r2, =0x00001821
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #26
    lsr	r1, r1, #28
    movs	r0, #3
    movs	r2, #0
    movs	r3, #0
    bl	F_080B2508
    movs	r0, #29
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_080B2508
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
