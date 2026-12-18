.file "_F_080BD608.S"
.thumb
F_080BD608:
    ldr	r0, =SysState
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    sub	r1, #48
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #3
    movs	r1, #1
    and	r0, r1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    bx	lr
