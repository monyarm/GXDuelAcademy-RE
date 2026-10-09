.file "_F_08014CF4.S"
.thumb
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    b	F_080152B0
.L_skip:
    ldr	r3, =PlayerDuelData
    lsl	r1, r4, #2
    add	r1, r1, r4
    lsl	r1, r1, #4
    movs	r0, #128
    ldr	r2, [sp, #44]
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #59
    movs	r0, #200
    ldrb	r1, [r1, #0]
    mul	r1, r0
    b	F_080152AA
    .ltorg
