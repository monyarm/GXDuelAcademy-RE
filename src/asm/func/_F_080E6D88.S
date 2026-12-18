.file "_F_080E6D88.S"
.thumb
F_080E6D88:
    push	{lr}
    ldr	r1, =SysState
    movs	r3, #128
    lsl	r3, r3, #2
    add	r2, r1, r3
    sub	r3, #6
    add	r1, r1, r3
    ldrh	r1, [r1, #0]
    ldrh	r3, [r2, #0]
    cmp	r3, r1
    beq	.L_return
    strh	r1, [r2, #0]
    bl	F_080F0F94
.L_return:
    pop	{r0}
    bx	r0
    .ltorg
