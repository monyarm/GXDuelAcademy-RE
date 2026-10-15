.file "_F_080F1D08.S"
.thumb
    ldr	r0, =SoundDriver
    movs	r1, #217
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrh	r2, [r0, #0]
    movs	r1, #1
    orr	r1, r2
    strh	r1, [r0, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
