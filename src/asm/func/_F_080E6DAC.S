.file "_F_080E6DAC.S"
.thumb
    push	{lr}
    add	r1, r0, #0
    ldr	r2, =UnkRam_0200A1C0
    ldrh	r0, [r2, #0]
    cmp	r0, r1
    beq	.L_return
    strh	r1, [r2, #0]
    add	r0, r1, #0
    bl	F_080F0DA0
.L_return:
    pop	{r0}
    bx	r0
    .ltorg
