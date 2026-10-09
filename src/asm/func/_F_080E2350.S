.file "_F_080E2350.S"
.thumb
    ldr	r1, =0x03000040
    movs	r0, #248
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #64
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, =0x04000050
    movs	r1, #0
    strh	r1, [r0, #0]
    add	r0, #4
    strh	r1, [r0, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
