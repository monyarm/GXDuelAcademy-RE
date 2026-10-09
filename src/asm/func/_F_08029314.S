.file "_F_08029314.S"
.thumb
    ldr	r1, =0x02020630
    ldr	r6, =0x0000034F
    add	r2, r1, r6
    movs	r0, #1
    ldrb	r3, [r2, #0]
    orr	r0, r3
    strb	r0, [r2, #0]
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r1, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    b	F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
