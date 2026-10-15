.file "_F_080ECBB8.S"
.thumb
    add	r1, r0, #0
    ldr	r2, =UnkRam_03001860
    cmp	r1, #6
    bls	.L_skip
    movs	r1, #6
.L_skip:
    lsl	r0, r1, #3
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r2, r0, r2
    movs	r0, #10
    ldrh	r1, [r2, #24]
    sub	r0, r0, r1
    movs	r1, #0
    strh	r0, [r2, #26]
    strh	r1, [r2, #24]
    ldr	r0, [r2, #0]
    ldrh	r0, [r0, #0]
    strh	r0, [r2, #20]
    ldrh	r1, [r2, #18]
    neg	r0, r1
    lsl	r0, r0, #2
    strh	r0, [r2, #22]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
