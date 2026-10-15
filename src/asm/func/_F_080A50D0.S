.file "_F_080A50D0.S"
.thumb
    ldr	r1, =VRAM + 0x71C0
    movs	r0, #0
    movs	r2, #0
.L_loop:
    strh	r2, [r1, #0]
    add	r1, #2
    add	r0, #1
    cmp	r0, #63
    bls	.L_loop
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
