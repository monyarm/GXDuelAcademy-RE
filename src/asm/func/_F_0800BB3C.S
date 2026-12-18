.file "_F_0800BB3C.S"
.thumb
F_0800BB3C:
    lsl	r0, r0, #24
    ldr	r2, =DuelState
    lsr	r0, r0, #19
    ldr	r1, =0xFFFFE01F
    ldrh	r3, [r2, #30]
    and	r1, r3
    orr	r1, r0
    strh	r1, [r2, #30]
    movs	r0, #31
    neg	r0, r0
    ldrb	r1, [r2, #30]
    and	r0, r1
    strb	r0, [r2, #30]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r2, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
