.file "_F_0809E094.S"
.thumb
    ldr	r1, =0x03001820
    ldrh	r0, [r1, #8]
    add	r0, #1
    strh	r0, [r1, #8]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
