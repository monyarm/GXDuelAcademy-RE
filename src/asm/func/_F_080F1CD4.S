.file "_F_080F1CD4.S"
.thumb
F_080F1CD4:
    ldr	r1, =SoundDriver
    movs	r2, #221
    lsl	r2, r2, #2
    add	r1, r1, r2
    strh	r0, [r1, #0]
    bx	lr
    .ltorg
    ldr	r2, =SoundDriver
    str	r0, [r2, #28]
    str	r1, [r2, #32]
    bx	lr
    .ltorg
