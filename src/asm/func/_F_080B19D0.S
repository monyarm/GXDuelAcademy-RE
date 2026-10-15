.file "_F_080B19D0.S"
.thumb
    ldr	r0, =CardListScreen
    ldr	r1, =0x00001821
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    movs	r0, #60
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #3
    b	.L_return
    .ltorg
.L_skip:
    lsl	r0, r1, #26
    lsr	r0, r0, #28
    sub	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    bx	lr
