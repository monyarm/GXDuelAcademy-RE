.file "_F_08074630.S"
.thumb
    push	{r4, r5, lr}
    ldr	r5, =UnkRam_02019EF0
    ldrb	r4, [r5, #2]
    cmp	r4, #0
    bne	.L_skip
    movs	r0, #1
    bl	F_0807414C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    strb	r4, [r5, #2]
    strb	r4, [r5, #3]
.L_skip_2:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
