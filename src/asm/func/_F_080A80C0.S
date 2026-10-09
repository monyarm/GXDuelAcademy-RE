.file "_F_080A80C0.S"
.thumb
    ldr	r0, =0x03000040
    movs	r1, #234
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r1, #0
    str	r1, [r0, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
