.file "_F_08013990.S"
.thumb
    movs	r0, #1
    ldr	r1, [sp, #48]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    b	F_08013B40
.L_skip:
    ldr	r0, [r7, #4]
    ldr	r2, =0xFFFFFE0C
    add	r0, r0, r2
    b	F_08013B3E
    .ltorg
