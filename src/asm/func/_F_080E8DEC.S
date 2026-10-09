.file "_F_080E8DEC.S"
.thumb
    push	{lr}
    bl	F_080E84C0
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =0x0202B0C0
    ldrh	r0, [r0, #8]
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #18
    bl	F_080E6DAC
    b	.L_skip_3
    .ltorg
.L_skip_2:
    movs	r0, #45
    bl	F_080E6DAC
.L_skip_3:
    movs	r0, #1
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
