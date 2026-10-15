.file "_F_0809DB10.S"
.thumb
    ldr	r0, =REG_BLDCNT
    ldr	r2, =0x00003F3F
    add	r1, r2, #0
    strh	r1, [r0, #0]
    ldr	r2, =REG_BLDY
    movs	r0, #0
    strh	r0, [r2, #0]
    ldr	r0, =REG_WININ
    strh	r1, [r0, #0]
    add	r0, #2
    strh	r1, [r0, #0]
    ldr	r1, =REG_WIN0H
    movs	r0, #240
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #160
    strh	r0, [r1, #0]
    sub	r2, #84
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r2, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
