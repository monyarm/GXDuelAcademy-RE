.file "loadPlaceName.S"
.thumb
LoadPlaceName:
    add	r1, r0, #0
    sub	r0, r1, #1
    cmp	r0, #24
    bls	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    ldr	r0, =D_097F0BB4 + 0x134
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r0, [r1, #0]
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
