.file "_F_080B8548.S"
.thumb
    push	{lr}
    ldr	r1, =CardListScreen
    ldr	r0, =0x0000180C
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =0x001000C8
    ldr	r2, =0x00002AD6
    movs	r1, #64
    bl	F_080E2DF4
.L_return:
    pop	{r0}
    bx	r0
    .ltorg
