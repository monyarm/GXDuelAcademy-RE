.file "_F_080148EC.S"
.thumb
    movs	r0, #3
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip
    bl	F_080152B0
.L_skip:
    ldr	r1, =PlayerDuelData
    ldr	r0, =0x00002B08
    ldr	r6, [sp, #56]
    add	r3, r6, #0
    mul	r3, r0
    add	r3, r3, r1
    ldrb	r1, [r3, #27]
    lsr	r0, r1, #7
    movs	r2, #63
    add	r1, r2, #0
    ldrb	r4, [r3, #28]
    and	r1, r4
    lsl	r1, r1, #1
    orr	r1, r0
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r1
    lsl	r0, r0, #4
    ldr	r1, [r7, #4]
    sub	r1, r1, r0
    str	r1, [r7, #4]
    ldrb	r5, [r3, #27]
    lsr	r0, r5, #7
    ldrb	r3, [r3, #28]
    and	r2, r3
    lsl	r2, r2, #1
    orr	r2, r0
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #3
    add	r0, r0, r2
    lsl	r0, r0, #4
    ldr	r1, [r7, #8]
    sub	r1, r1, r0
    str	r1, [r7, #8]
    bl	F_080152B0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
