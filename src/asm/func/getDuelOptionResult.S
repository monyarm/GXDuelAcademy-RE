.file "getDuelOptionResult.S"
.thumb
GetDuelOptionResult:
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    movs	r2, #160
    lsl	r2, r2, #21
    add	r0, r0, r2
    lsr	r0, r0, #16
    cmp	r0, #19
    bls	.L_skip
    ldr	r0, =0x0000FFFF
    b	.L_return
    .ltorg
.L_skip:
    ldr	r2, =0xFFFF1400
    add	r0, r1, r2
    ldr	r1, =UnkRam_02020630
    lsl	r0, r0, #1
    movs	r2, #193
    lsl	r2, r2, #2
    add	r1, r1, r2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
.L_return:
    bx	lr
    .ltorg
