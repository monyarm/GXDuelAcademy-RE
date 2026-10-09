.file "_F_08014A90.S"
.thumb
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip
    bl	F_080152B0
.L_skip:
    ldr	r0, =PlayerDuelData
    ldr	r5, =0x0000562E
    add	r0, r0, r5
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    ldr	r6, [sp, #56]
    cmp	r6, r0
    bne	.L_skip_2
    bl	F_080152B0
.L_skip_2:
    movs	r0, #28
    and	r0, r1
    cmp	r0, #12
    beq	.L_skip_3
    bl	F_080152B0
.L_skip_3:
    ldr	r0, [r7, #4]
    movs	r1, #150
    lsl	r1, r1, #1
    bl	F_080152AC
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
