.file "_F_080ED3A0.S"
.thumb
    ldr	r1, =REG_BG0HOFS
    ldr	r2, =MapScreen
    ldr	r0, [r2, #0]
    asr	r0, r0, #4
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r0, [r2, #4]
    asr	r0, r0, #4
    strh	r0, [r1, #0]
    bx	lr
    .ltorg
