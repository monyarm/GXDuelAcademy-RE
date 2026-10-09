.file "_F_080149FA.S"
.thumb
    movs	r0, #1
    ldr	r2, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    bl	F_080152B0
.L_skip:
    ldr	r0, [sp, #44]
    movs	r1, #14
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    bl	F_080152B0
.L_skip_2:
    ldr	r0, [r7, #4]
    ldr	r3, =0x00000BB8
    add	r0, r0, r3
    bl	F_080152AE
    .ltorg
