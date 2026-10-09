.file "_F_0800A31C.S"
.thumb
    ldr	r0, =0x02019F00
    movs	r1, #0
    strb	r1, [r0, #14]
    strb	r1, [r0, #15]
    movs	r1, #16
    ldrb	r2, [r0, #1]
    orr	r1, r2
    strb	r1, [r0, #1]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
