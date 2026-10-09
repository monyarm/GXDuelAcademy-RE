.file "_F_08014A4A.S"
.thumb
    movs	r0, #1
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip
    bl	F_080152B0
.L_skip:
    ldr	r0, =PlayerDuelData
    ldr	r6, =0x0000562E
    add	r0, r0, r6
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    ldr	r2, [sp, #56]
    cmp	r2, r0
    beq	.L_skip_2
    bl	F_080152B0
.L_skip_2:
    movs	r0, #28
    and	r0, r1
    cmp	r0, #12
    beq	.L_skip_3
    bl	F_080152B0
.L_skip_3:
    ldr	r0, [r7, #4]
    movs	r3, #150
    lsl	r3, r3, #1
    add	r0, r0, r3
    bl	F_080152AE
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
