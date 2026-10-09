.file "_F_08014E6C.S"
.thumb
    movs	r0, #1
    ldr	r5, [sp, #48]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip
    b	F_080152B0
.L_skip:
    ldr	r0, [sp, #44]
    movs	r1, #19
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    b	F_080152B0
.L_skip_2:
    ldr	r0, [r7, #4]
    ldr	r6, =0x00000BB8
    add	r0, r0, r6
    b	F_080152AE
    .ltorg
