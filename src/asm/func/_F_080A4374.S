.file "_F_080A4374.S"
.thumb
    ldr	r2, =REG_BG2CNT
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FF7F
    and	r0, r1
    strh	r0, [r2, #0]
    sub	r2, #12
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #3
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    bx	lr
    .ltorg
