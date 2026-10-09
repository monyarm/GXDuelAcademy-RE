.file "_F_08015078.S"
.thumb
    movs	r0, #1
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip
    b	F_080152B0
.L_skip:
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    ldr	r6, [sp, #44]
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #58
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #5
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r1
    lsl	r0, r0, #2
    b	F_0801517A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
