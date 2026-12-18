.file "_F_08041760.S"
.thumb
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #15
    ldrb	r1, [r1, #8]
    and	r0, r1
.L_skip_3:
    movs	r0, #0
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
