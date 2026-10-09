.file "_F_080B7050.S"
.thumb
    ldr	r1, [r0, #0]
    lsl	r0, r1, #13
    cmp	r0, #0
    bge	.L_skip
    lsl	r0, r1, #11
    lsr	r0, r0, #30
    add	r0, #1
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    bx	lr
