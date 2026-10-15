.file "_F_0809DBA0.S"
.thumb
    ldr	r2, =UnkRam_03003280
    movs	r3, #0
    strh	r3, [r2, #0]
    strh	r3, [r2, #2]
    str	r0, [r2, #4]
    strh	r1, [r2, #8]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
