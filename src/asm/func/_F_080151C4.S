.file "_F_080151C4.S"
.thumb
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    .hword 0xD070   @ beq.n	0x80152b0
    ldr	r2, =PlayerDuelData
    ldr	r0, =0x00002B08
    ldr	r3, [sp, #56]
    add	r1, r3, #0
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r4, [r1, #27]
    lsr	r2, r4, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    .hword 0xD161   @ bne.n	0x80152b0
    ldr	r0, [r7, #4]
    movs	r5, #250
    lsl	r5, r5, #2
    add	r0, r0, r5
    b	F_080152AE
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
