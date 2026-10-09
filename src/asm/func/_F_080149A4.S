.file "_F_080149A4.S"
.thumb
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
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
    movs	r5, #250
    lsl	r5, r5, #2
    add	r0, r0, r5
    bl	F_080152AE
