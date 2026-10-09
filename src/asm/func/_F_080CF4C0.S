.file "_F_080CF4C0.S"
.thumb
    movs	r1, #0
    ldr	r3, =0x00000FFF
    add	r2, r3, #0
.L_loop:
    strh	r2, [r0, #0]
    add	r0, #2
    add	r1, #1
    cmp	r1, #15
    bls	.L_loop
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
