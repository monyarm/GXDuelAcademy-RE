.file "_F_080E137C.S"
.thumb
    ldr	r1, =TextState
    str	r0, [r1, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
