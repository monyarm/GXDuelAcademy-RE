.file "_F_080C4800.S"
.thumb
    ldr	r0, =0x04000042
    movs	r1, #0
    strh	r1, [r0, #0]
    add	r0, #4
    strh	r1, [r0, #0]
    ldr	r1, =0x0400004A
    movs	r0, #63
    strh	r0, [r1, #0]
    ldr	r2, =0x04000048
    ldrh	r1, [r2, #0]
    movs	r0, #15
    and	r0, r1
    strh	r0, [r2, #0]
    sub	r2, #72
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000BFFF
    and	r0, r1
    strh	r0, [r2, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
