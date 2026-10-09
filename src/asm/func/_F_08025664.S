.file "_F_08025664.S"
.thumb
    ldr	r1, =PlayerDuelData
    str	r0, [r1, #4]
    ldr	r2, =0x00002B0C
    add	r1, r1, r2
    str	r0, [r1, #0]
    bx	lr
    .ltorg
