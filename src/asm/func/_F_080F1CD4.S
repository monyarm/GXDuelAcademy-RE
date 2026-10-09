.file "_F_080F1CD4.S"
.thumb
    ldr	r1, =0x03000B48
    movs	r2, #221
    lsl	r2, r2, #2
    add	r1, r1, r2
    strh	r0, [r1, #0]
    bx	lr
    .ltorg
    ldr	r2, =0x03000B48
    str	r0, [r2, #28]
    str	r1, [r2, #32]
    bx	lr
    .ltorg
