.file "_F_08014A28.S"
.thumb
    movs	r1, #1
    ldr	r0, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    bl	F_080152B0
.L_skip:
    ldr	r4, [sp, #56]
    sub	r0, r1, r4
    bl	F_08010BEC
    movs	r1, #200
    mul	r1, r0
    ldr	r0, [r7, #4]
    sub	r0, r0, r1
    bl	F_080152AE
