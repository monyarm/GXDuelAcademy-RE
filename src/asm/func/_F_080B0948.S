.file "_F_080B0948.S"
.thumb
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldr	r1, =BaseMemoryAddr
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =card_stats
    lsl	r1, r2, #2
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_2
    cmp	r0, #22
    bne	.L_skip
    movs	r0, #224
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #17
    cmp	r0, #5
    bne	.L_skip
.L_loop:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #224
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #17
    cmp	r0, #1
    bne	.L_loop
.L_skip:
    movs	r0, #0
.L_return:
    bx	lr
