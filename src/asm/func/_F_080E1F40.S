.file "_F_080E1F40.S"
.thumb
    add	r2, r0, #0
    b	.L_skip
.L_loop:
    cmp	r0, #64
    bne	.L_skip_2
    add	r1, #2
.L_skip_2:
    ldrb	r0, [r1, #0]
    strb	r0, [r2, #0]
    add	r1, #1
    add	r2, #1
.L_skip:
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_loop
    movs	r0, #0
    strb	r0, [r2, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
