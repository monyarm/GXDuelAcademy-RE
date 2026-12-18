.file "_F_080ABAB0.S"
.thumb
F_080ABAB0:
    ldr	r2, =CardListData
    ldr	r0, =0x0000E189
    add	r1, r2, r0
    movs	r0, #120
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #32
    beq	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    ldr	r1, =CARD_LIST_HALF_SIZE
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #21
.L_return:
    bx	lr
    .ltorg
