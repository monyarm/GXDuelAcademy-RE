.file "clearDuelOptionResult.S"
.thumb
ClearDuelOptionResult:
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    movs	r2, #160
    lsl	r2, r2, #21
    add	r0, r0, r2
    lsr	r0, r0, #16
    cmp	r0, #19
    bhi	.L_return
    ldr	r2, =0xFFFF1400
    add	r0, r1, r2
    ldr	r2, =UnkRam_02020630
    movs	r1, #210
    lsl	r1, r1, #2
    add	r2, r2, r1
    movs	r1, #1
    lsl	r1, r0
    ldr	r0, [r2, #0]
    bic	r0, r1
    str	r0, [r2, #0]
.L_return:
    bx	lr
    .ltorg
