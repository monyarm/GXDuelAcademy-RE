.file "_F_08014D2C.S"
.thumb
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip
    b	F_080152B0
.L_skip:
    ldr	r3, =PlayerDuelData
    lsl	r1, r4, #2
    add	r1, r1, r4
    lsl	r1, r1, #4
    movs	r0, #128
    ldr	r4, [sp, #44]
    and	r0, r4
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #59
    ldrb	r5, [r1, #0]
    lsl	r0, r5, #2
    add	r0, r0, r5
    .hword 0xE2A3   @ b.n	0x80152a4
    .ltorg
