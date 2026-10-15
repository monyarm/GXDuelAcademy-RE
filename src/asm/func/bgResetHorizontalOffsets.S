.file "bgResetHorizontalOffsets.S"
.thumb
BgResetHorizontalOffsets:
    ldr	r0, =REG_BG0HOFS
    movs	r1, #0
    strh	r1, [r0, #0]
    add	r0, #4
    strh	r1, [r0, #0]
    add	r0, #4
    strh	r1, [r0, #0]
    add	r0, #4
    strh	r1, [r0, #0]
    bx	lr
    .ltorg
