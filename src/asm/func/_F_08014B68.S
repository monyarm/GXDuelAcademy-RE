.file "_F_08014B68.S"
.thumb
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip
    b	F_080152B0
.L_skip:
    lsl	r0, r4, #2
    add	r0, r0, r4
    lsl	r0, r0, #4
    movs	r5, #128
    ldr	r1, [sp, #44]
    and	r1, r5
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    ldr	r4, =0x00002B08
    mul	r1, r4
    add	r0, r0, r1
    ldr	r1, =PlayerDuelData
    add	r0, r0, r1
    add	r0, #60
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    bne	.L_skip_2
    b	F_080152B0
.L_skip_2:
    add	r2, r3, #0
    and	r2, r6
    add	r0, r2, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bhi	.L_skip_3
    b	F_080152B0
.L_skip_3:
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    add	r0, r3, #0
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    ldr	r2, =PlayerDuelData
    add	r1, r1, r2
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r4, r6, #0
    and	r4, r0
    cmp	r4, #0
    beq	.L_skip_4
    b	F_080152B0
.L_skip_4:
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_5
    b	F_080152B0
.L_skip_5:
    add	r0, r3, #0
    add	r1, sp, #8
    movs	r2, #3
    bl	F_08012460
    ldr	r1, [sp, #12]
    str	r1, [r7, #4]
    ldr	r0, [sp, #16]
    str	r0, [r7, #8]
    cmp	r1, #0
    bge	.L_skip_6
    str	r4, [r7, #4]
.L_skip_6:
    ldr	r0, [r7, #8]
    cmp	r0, #0
    blt	.L_skip_7
    bl	F_08015980
.L_skip_7:
    str	r4, [r7, #8]
    bl	F_08015980
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
