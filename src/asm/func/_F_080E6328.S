.file "_F_080E6328.S"
.thumb
F_080E6328:
    add	r2, r0, #0
    add	r3, r1, #0
    cmp	r2, #1
    bcs	.L_skip
    movs	r2, #1
.L_skip:
    ldr	r0, =0x0000017F
    cmp	r2, r0
    bls	.L_skip_2
    add	r2, r0, #0
.L_skip_2:
    ldr	r0, =BaseMemoryAddr
    lsl	r1, r2, #3
    add	r1, r1, r0
    ldr	r0, =0x00004F04
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    ldr	r1, [r1, #4]
    str	r0, [r3, #0]
    str	r1, [r3, #4]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
