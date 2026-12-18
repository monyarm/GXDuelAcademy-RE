.file "_F_080A2DF0.S"
.thumb
F_080A2DF0:
    ldr	r1, =REG_BG0CNT
    ldrh	r2, [r1, #0]
    ldr	r3, =0x0000FFFC
    add	r0, r3, #0
    and	r0, r2
    strh	r0, [r1, #0]
    ldrh	r0, [r1, #0]
    strh	r0, [r1, #0]
    ldr	r2, =REG_BG1CNT
    ldrh	r1, [r2, #0]
    add	r0, r3, #0
    and	r0, r1
    strh	r0, [r2, #0]
    ldrh	r0, [r2, #0]
    movs	r1, #1
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =REG_BG2CNT
    ldrh	r2, [r1, #0]
    add	r0, r3, #0
    and	r0, r2
    strh	r0, [r1, #0]
    ldrh	r0, [r1, #0]
    movs	r2, #2
    orr	r0, r2
    strh	r0, [r1, #0]
    add	r1, #2
    ldrh	r0, [r1, #0]
    and	r3, r0
    strh	r3, [r1, #0]
    ldrh	r0, [r1, #0]
    orr	r0, r2
    strh	r0, [r1, #0]
    add	r1, #68
    movs	r0, #16
    strh	r0, [r1, #0]
    sub	r1, #2
    ldr	r2, =0x00003F3F
    add	r0, r2, #0
    strh	r0, [r1, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
