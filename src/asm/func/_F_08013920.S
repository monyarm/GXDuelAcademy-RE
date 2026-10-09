.file "_F_08013920.S"
.thumb
    movs	r0, #1
    ldr	r3, [sp, #48]
    and	r0, r3
    add	r5, #1
    mov	r9, r5
    ldr	r4, [sp, #52]
    add	r4, #1
    mov	r8, r4
    cmp	r0, #0
    bne	.L_skip
    b	F_08013B40
.L_skip:
    ldr	r0, [r7, #4]
    movs	r5, #150
    lsl	r5, r5, #1
    b	F_08013B3C
