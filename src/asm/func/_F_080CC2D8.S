.file "_F_080CC2D8.S"
.thumb
    movs	r1, #0
    ldr	r0, =BaseMemoryAddr
    movs	r2, #0
    ldr	r3, =0x00004E9E
    add	r0, r0, r3
.L_loop:
    strh	r2, [r0, #0]
    add	r0, #4
    add	r1, #1
    cmp	r1, #25
    bls	.L_loop
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
