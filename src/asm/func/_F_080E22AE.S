.file "_F_080E22AE.S"
.thumb
    ldrb	r2, [r0, #0]
    ldrb	r3, [r1, #0]
    cmp	r2, r3
    .hword 0xD0F5   @ beq.n	0x80e22a2
    ldrb	r0, [r0, #0]
    ldrb	r1, [r1, #0]
    sub	r0, r0, r1
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
