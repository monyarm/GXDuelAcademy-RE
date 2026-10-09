.file "_F_080E22A0.S"
.thumb
    b	F_080E22AE
    cmp	r2, #0
    bne	.L_skip
    movs	r0, #0
    .hword 0xE008   @ b.n	0x80e22bc
.L_skip:
    add	r0, #1
    add	r1, #1
