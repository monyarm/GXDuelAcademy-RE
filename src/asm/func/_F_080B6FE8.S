.file "_F_080B6FE8.S"
.thumb
    lsl	r0, r0, #16
    ldr	r1, =card_stats
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip
    cmp	r0, #22
    beq	.L_skip_2
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #22
    b	.L_return
.L_skip_2:
    movs	r0, #21
.L_return:
    bx	lr
