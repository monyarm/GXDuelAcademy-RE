.file "_F_080ED3A0.S"
.thumb
    ldr	r1, =0x04000010
    ldr	r2, =0x03001930
    ldr	r0, [r2, #0]
    asr	r0, r0, #4
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r0, [r2, #4]
    asr	r0, r0, #4
    strh	r0, [r1, #0]
    bx	lr
    .ltorg
