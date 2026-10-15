.file "_F_080F0EE8.S"
.thumb
    ldr	r1, =SoundDriver
    ldr	r2, =0x00000381
    add	r3, r1, r2
    movs	r2, #0
    strb	r2, [r3, #0]
    movs	r2, #224
    lsl	r2, r2, #2
    add	r1, r1, r2
    strb	r0, [r1, #0]
    bx	lr
    .ltorg
