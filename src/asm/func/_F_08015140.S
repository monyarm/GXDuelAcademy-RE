.file "_F_08015140.S"
.thumb
    movs	r0, #3
    ldr	r3, [sp, #48]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip
    b	F_080152B0
.L_skip:
    ldr	r0, [sp, #56]
    add	r1, r2, #0
    bl	F_08011B30
    add	r2, r0, #0
    cmp	r2, #0
    bge	.L_skip_2
    lsl	r0, r2, #5
    sub	r0, r0, r2
    lsl	r0, r0, #2
    add	r0, r0, r2
    lsl	r0, r0, #3
    ldr	r1, [r7, #8]
    sub	r1, r1, r0
    str	r1, [r7, #8]
.L_skip_2:
    cmp	r2, #0
    bgt	.L_skip_3
    b	F_080152B0
.L_skip_3:
    lsl	r0, r2, #5
    sub	r0, r0, r2
    lsl	r0, r0, #2
    add	r0, r0, r2
