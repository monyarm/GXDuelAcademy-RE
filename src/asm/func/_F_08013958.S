.file "_F_08013958.S"
.thumb
    movs	r0, #1
    ldr	r2, [sp, #48]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    b	F_08013B40
.L_skip:
    ldr	r0, [r7, #4]
    movs	r3, #250
    lsl	r3, r3, #1
    add	r0, r0, r3
    b	F_08013B3E
