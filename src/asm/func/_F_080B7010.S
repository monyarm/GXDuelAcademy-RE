.file "_F_080B7010.S"
.thumb
F_080B7010:
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bhi	.L_skip
    cmp	r1, #0
    beq	.L_skip
    ldr	r0, =card_stats
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bgt	.L_skip
    cmp	r0, #21
    blt	.L_skip
    movs	r0, #224
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #17
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    bx	lr
