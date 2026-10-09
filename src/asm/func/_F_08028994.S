.file "_F_08028994.S"
.thumb
    ldrh	r1, [r6, #2]
    add	r2, r6, #4
    movs	r0, #0
    movs	r3, #8
    bl	F_080269D0
    ldr	r0, =PlayerDuelData
    ldr	r3, =0x00005641
    add	r0, r0, r3
    mov	r1, r8
    ldrb	r4, [r0, #0]
    orr	r1, r4
    strb	r1, [r0, #0]
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r5, #0]
    and	r0, r6
    b	F_08028D5A
    .ltorg
