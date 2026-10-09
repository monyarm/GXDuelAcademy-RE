.file "_F_0801396E.S"
.thumb
    movs	r0, #1
    ldr	r4, [sp, #48]
    and	r0, r4
    add	r5, #1
    mov	r9, r5
    ldr	r5, [sp, #52]
    add	r5, #1
    mov	r8, r5
    cmp	r0, #0
    bne	.L_skip
    b	F_08013B40
.L_skip:
    ldr	r0, [r7, #8]
    movs	r6, #250
    lsl	r6, r6, #1
    add	r0, r0, r6
    str	r0, [r7, #8]
    b	F_08013B40
