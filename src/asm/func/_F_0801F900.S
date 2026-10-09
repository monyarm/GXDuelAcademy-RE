.file "_F_0801F900.S"
.thumb
    push	{lr}
    bl	F_08011270
    add	r1, r0, #0
    ldr	r0, =0x000010F4
    cmp	r1, r0
    beq	.L_skip
    ldr	r0, =0x0000150B
    cmp	r1, r0
    bne	.L_skip_2
.L_skip:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
