.file "_F_080943A8.S"
.thumb
    ldr	r2, =0x04000008
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFC
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =0x04000010
    movs	r0, #0
    strh	r0, [r1, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
