.file "_F_080B6F58.S"
.thumb
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bhi	.L_skip
    cmp	r1, #0
    bne	.L_skip_2
.L_skip:
    movs	r0, #3
    neg	r0, r0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =card_stats
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_3
    cmp	r0, #22
    bne	.L_skip_4
    movs	r0, #1
    neg	r0, r0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #2
    neg	r0, r0
    b	.L_return
.L_skip_4:
    movs	r0, #240
    lsl	r0, r0, #21
    and	r1, r0
    lsr	r0, r1, #25
.L_return:
    bx	lr
