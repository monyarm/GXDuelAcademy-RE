.file "bgResetVerticalOffsets.S"
.thumb
BgResetVerticalOffsets:
    ldr	r0, =REG_BG0VOFS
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
