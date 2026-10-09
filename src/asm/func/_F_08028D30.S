.file "_F_08028D30.S"
.thumb
    movs	r0, #0
    bl	F_08026F80
    ldr	r1, =0x02020630
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r1, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    b	F_0802938C
    .ltorg
