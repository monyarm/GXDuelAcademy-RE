.file "_F_080D64DC.S"
.thumb
    ldr	r1, =REG_WINOUT
    movs	r0, #63
    strh	r0, [r1, #0]
    sub	r1, #2
    movs	r0, #59
    strh	r0, [r1, #0]
    sub	r1, #4
    movs	r0, #160
    strh	r0, [r1, #0]
    sub	r1, #4
    movs	r0, #240
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #144
    lsl	r3, r3, #6
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
