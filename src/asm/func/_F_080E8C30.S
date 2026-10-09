.file "_F_080E8C30.S"
.thumb
    ldr	r1, =0x0202B0C0
    ldrh	r0, [r1, #4]
    add	r0, #1
    strh	r0, [r1, #4]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
