.file "_F_08028CE4.S"
.thumb
    ldr	r4, =0x02020984
    add	r0, r4, #0
    movs	r1, #0
    bl	F_080083F8
    sub	r1, r4, #3
    movs	r0, #128
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    sub	r4, #8
    movs	r0, #5
    neg	r0, r0
    ldrb	r3, [r4, #0]
    and	r0, r3
    b	F_080293A8
    .ltorg
