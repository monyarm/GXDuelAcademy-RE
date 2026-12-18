.file "_F_080E22A0.S"
.thumb
F_080E22A0:
    b	F_080E22AE
.L_loop:
    cmp	r2, #0
    bne	.L_skip
    movs	r0, #0
    b	F_080E22BC
.L_skip:
    add	r0, #1
    add	r1, #1
F_080E22AE:
    ldrb	r2, [r0, #0]
    ldrb	r3, [r1, #0]
    cmp	r2, r3
    beq	.L_loop
    ldrb	r0, [r0, #0]
    ldrb	r1, [r1, #0]
    sub	r0, r0, r1
F_080E22BC:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
