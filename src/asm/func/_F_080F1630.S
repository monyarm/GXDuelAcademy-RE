.file "_F_080F1630.S"
.thumb
    ldr	r0, =SoundDriver
    ldr	r0, [r0, #24]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
