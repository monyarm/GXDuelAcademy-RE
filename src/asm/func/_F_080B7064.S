.file "_F_080B7064.S"
.thumb
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r2, =BaseMemoryAddr
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldrh	r1, [r1, #4]
    lsr	r0, r1, #3
    lsl	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    bx	lr
