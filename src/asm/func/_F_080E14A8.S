.file "_F_080E14A8.S"
.thumb
    push	{lr}
    ldr	r0, =0x080000AE
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip
    movs	r0, #0
    .hword 0xF7FF, 0xFFF5   @ bl	0x80e14a4
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #1
    .hword 0xF7FF, 0xFFEF   @ bl	0x80e14a4
.L_return:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
