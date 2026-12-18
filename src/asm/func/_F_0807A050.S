.file "_F_0807A050.S"
.thumb
F_0807A050:
    add	r2, r0, #0
    cmp	r2, #99
    bls	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    ldr	r0, =deck_pool_table
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #2
    add	r0, #8
    add	r1, r1, r0
    ldr	r0, [r1, #0]
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    ldr	r2, =deck_pool_table
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldr	r0, [r1, #0]
    ldr	r0, [r0, #12]
    bx	lr
    .ltorg
