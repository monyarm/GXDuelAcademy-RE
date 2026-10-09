.file "_F_080DE6C8.S"
.thumb
    ldr	r1, =0x02006190
    movs	r0, #2
    ldrb	r1, [r1, #8]
    and	r0, r1
    add	r0, #10
    bx	lr
    .ltorg
