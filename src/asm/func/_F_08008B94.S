.file "_F_08008B94.S"
.thumb
F_08008B94:
    ldr	r2, =DuelState
    ldrb	r1, [r2, #24]
    movs	r0, #30
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    movs	r0, #31
    neg	r0, r0
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #24]
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
