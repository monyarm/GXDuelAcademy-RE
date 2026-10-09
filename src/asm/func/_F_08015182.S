.file "_F_08015182.S"
.thumb
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip
    b	F_080152B0
.L_skip:
    ldr	r0, [sp, #44]
    movs	r1, #27
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, [r7, #4]
    movs	r5, #250
    lsl	r5, r5, #1
    add	r0, r0, r5
    str	r0, [r7, #4]
.L_skip_2:
    ldr	r0, [sp, #44]
    movs	r1, #28
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_3
    b	F_080152B0
.L_skip_3:
    ldr	r0, [r7, #4]
    ldr	r6, =0xFFFFFE0C
    add	r0, r0, r6
    b	F_080152AE
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
