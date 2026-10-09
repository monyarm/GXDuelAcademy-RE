.file "_F_08014DA4.S"
.thumb
    movs	r1, #1
    ldr	r0, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    b	F_080152B0
.L_skip:
    ldr	r3, [sp, #56]
    sub	r0, r1, r3
    bl	F_08010BEC
    lsl	r1, r0, #5
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r0
    b	F_080152A8
