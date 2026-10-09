.file "_F_08015018.S"
.thumb
    movs	r0, #1
    ldr	r6, [sp, #48]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip
    b	F_080152B0
.L_skip:
    ldr	r0, [sp, #44]
    movs	r1, #14
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    b	F_080152B0
.L_skip_2:
    ldr	r0, [r7, #4]
    movs	r1, #250
    lsl	r1, r1, #2
    b	F_080152AC
