.file "_F_080286D0.S"
.thumb
    ldr	r1, =0x02020630
    movs	r3, #211
    lsl	r3, r3, #2
    add	r1, r1, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    bl	F_080293C4
    .ltorg
