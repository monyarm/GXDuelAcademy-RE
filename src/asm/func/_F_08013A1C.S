.file "_F_08013A1C.S"
.thumb
    movs	r0, #1
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip
    b	F_08013B40
.L_skip:
    ldrh	r0, [r7, #0]
    bl	F_080DD52C
    cmp	r0, #0
    bne	.L_skip_2
    b	F_08013B40
.L_skip_2:
    ldrb	r6, [r7, #3]
    lsl	r0, r6, #28
    lsr	r0, r0, #28
    cmp	r0, #6
    bls	.L_skip_3
    b	F_08013B40
.L_skip_3:
    ldr	r0, [r7, #4]
    ldr	r1, =0x000005DC
    b	F_08013AF6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
