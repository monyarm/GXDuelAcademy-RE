.file "_F_080E1484.S"
.thumb
    ldr	r3, =str_yugiohgx
    ldr	r2, =UnkRam_0200384E
    movs	r1, #7
.L_loop:
    ldrb	r0, [r3, #0]
    strb	r0, [r2, #0]
    add	r3, #1
    add	r2, #1
    sub	r1, #1
    cmp	r1, #0
    bge	.L_loop
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
F_080E14A4:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
