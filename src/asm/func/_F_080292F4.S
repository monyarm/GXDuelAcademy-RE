.file "_F_080292F4.S"
.thumb
    ldr	r0, =0x0000034F
    add	r1, r6, r0
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r3, #211
    lsl	r3, r3, #2
    add	r1, r6, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    b	F_0802938C
    .ltorg
