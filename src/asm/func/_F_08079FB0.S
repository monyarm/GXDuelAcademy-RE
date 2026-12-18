.file "_F_08079FB0.S"
.thumb
F_08079FB0:
    add	r3, r0, #0
    movs	r1, #0
    ldr	r0, =deck_pool_table
    add	r2, r0, #0
    add	r2, #16
.L_loop:
    ldr	r0, [r2, #0]
    sub	r0, #1
    cmp	r0, r3
    bne	.L_skip
    add	r0, r1, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r2, #20
    add	r1, #1
    cmp	r1, #99
    bls	.L_loop
    movs	r0, #1
    neg	r0, r0
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
