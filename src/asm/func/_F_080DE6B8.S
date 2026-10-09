.file "_F_080DE6B8.S"
.thumb
    ldr	r0, =0x02006190
    ldrb	r0, [r0, #8]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    add	r0, #5
    bx	lr
    .ltorg
