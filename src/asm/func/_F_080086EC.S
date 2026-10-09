.file "_F_080086EC.S"
.thumb
    movs	r1, #128
    lsl	r1, r1, #9
    lsl	r1, r0
    lsr	r1, r1, #16
    ldr	r0, =0x02019F00
    ldr	r2, =0x0000063C
    add	r0, r0, r2
    ldrh	r2, [r0, #0]
    bic	r2, r1
    add	r1, r2, #0
    strh	r1, [r0, #0]
    bx	lr
    .ltorg
