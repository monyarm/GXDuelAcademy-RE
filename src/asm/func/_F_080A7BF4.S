.file "_F_080A7BF4.S"
.thumb
    push	{lr}
    ldr	r0, =0x03000040
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldrb	r0, [r0, #17]
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    bl	F_080A6B24
    b	.L_return
.L_skip_2:
    bl	F_080A6B70
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
