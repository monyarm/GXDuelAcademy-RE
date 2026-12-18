.file "_F_080DD924.S"
.thumb
F_080DD924:
    lsl	r0, r0, #16
    movs	r2, #0
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =card_stat_text
.L_loop:
    ldrh	r3, [r0, #0]
    cmp	r3, r1
    bne	.L_skip
    add	r0, r2, #0
    b	.L_return
    .ltorg
.L_skip:
    add	r0, #20
    add	r2, #1
    cmp	r2, #9
    bls	.L_loop
    movs	r0, #1
    neg	r0, r0
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
