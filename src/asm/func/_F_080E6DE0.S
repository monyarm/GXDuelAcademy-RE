.file "_F_080E6DE0.S"
.thumb
    ldr	r1, =UnkRam_0200A1C0
    ldr	r2, =0x0000FFFF
    add	r0, r2, #0
    strh	r0, [r1, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
