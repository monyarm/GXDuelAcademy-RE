.file "_F_080A8810.S"
.thumb
    ldr	r1, =ScreenWork
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    bx	lr
    .ltorg
