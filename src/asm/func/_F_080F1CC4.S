.file "_F_080F1CC4.S"
.thumb
F_080F1CC4:
    ldr	r1, =SoundDriver
    movs	r2, #231
    lsl	r2, r2, #2
F_080F1CCA:
    add	r1, r1, r2
    strb	r0, [r1, #0]
    bx	lr
    .ltorg
