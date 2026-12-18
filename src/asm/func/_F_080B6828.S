.file "_F_080B6828.S"
.thumb
F_080B6828:
    lsl	r0, r0, #18
    lsr	r0, r0, #16
    ldr	r2, =REG_BLDCNT
    movs	r3, #253
    lsl	r3, r3, #6
    add	r1, r3, #0
    strh	r1, [r2, #0]
    ldr	r3, =REG_BLDALPHA
    lsl	r2, r0, #24
    lsr	r2, r2, #24
    movs	r1, #16
    sub	r1, r1, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r2, r1
    strh	r2, [r3, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
