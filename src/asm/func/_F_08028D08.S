.file "_F_08028D08.S"
.thumb
    movs	r4, #213
    lsl	r4, r4, #2
    add	r0, r6, r4
    movs	r1, #1
    bl	F_080083F8
    ldr	r0, =0x00000351
    add	r1, r6, r0
    movs	r0, #128
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #5
    neg	r0, r0
    ldrb	r3, [r5, #0]
    and	r0, r3
    b	F_08028D5A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
