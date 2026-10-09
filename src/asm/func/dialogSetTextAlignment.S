.file "dialogSetTextAlignment.S"
.thumb
DialogSetTextAlignment:
    add	r3, r0, #0
    ldr	r0, =0x03000040
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    cmp	r2, #0
    beq	.L_return
    ldr	r1, [r2, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    cmp	r3, #2
    bls	.L_skip
    movs	r3, #2
.L_skip:
    movs	r0, #7
    neg	r0, r0
    and	r1, r0
    lsl	r0, r3, #1
    orr	r1, r0
    str	r1, [r2, #0]
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
