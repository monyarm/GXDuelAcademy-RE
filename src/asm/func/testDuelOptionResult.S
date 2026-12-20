.file "testDuelOptionResult.S"
.thumb
TestDuelOptionResult:
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    movs	r1, #160
    lsl	r1, r1, #21
    add	r0, r0, r1
    lsr	r0, r0, #16
    cmp	r0, #19
    bhi	.L_skip
    ldr	r0, =0xFFFF1400
    add	r2, r2, r0
    ldr	r1, =UnkRam_02020630
    movs	r0, #210
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #1
    lsl	r0, r2
    ldr	r1, [r1, #0]
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_2
    movs	r1, #1
.L_skip_2:
    add	r0, r1, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    bx	lr
