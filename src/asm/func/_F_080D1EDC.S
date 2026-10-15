.file "_F_080D1EDC.S"
.thumb
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r1, =REG_BG3HOFS
    movs	r2, #136
    lsl	r2, r2, #1
    add	r0, r0, r2
    strh	r0, [r1, #0]
    bx	lr
    .ltorg
