.file "_F_080F19F0.S"
.thumb
    push	{lr}
    add	r2, r0, #0
    ldr	r3, =0x03000B48
    movs	r1, #217
    lsl	r1, r1, #2
    add	r0, r3, r1
    ldrh	r1, [r0, #0]
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    cmp	r2, #0
    blt	.L_skip_2
    ldr	r1, =0x0000036A
    add	r0, r3, r1
    movs	r3, #0
    ldrsh	r0, [r0, r3]
    cmp	r2, r0
    bne	.L_skip_3
.L_skip_2:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =0x00000366
    add	r1, r3, r0
    movs	r3, #0
    ldrsh	r0, [r1, r3]
    cmp	r0, #0
    blt	.L_skip_3
    cmp	r2, #0
    blt	.L_skip_4
    cmp	r0, r2
    bne	.L_skip_3
.L_skip_4:
    movs	r0, #2
    b	.L_return
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
