.file "_F_080CB924.S"
.thumb
    movs	r1, #0
    cmp	r0, #6
    bne	.L_skip
    movs	r1, #150
    lsl	r1, r1, #1
.L_skip:
    add	r0, r1, #0
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
