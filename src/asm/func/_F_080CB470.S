.file "_F_080CB470.S"
.thumb
F_080CB470:
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00004CE8
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r1, r0, #28
    movs	r0, #150
    cmp	r1, #2
    bls	.L_return
    movs	r0, #162
    cmp	r1, #10
    bhi	.L_return
    movs	r0, #156
.L_return:
    bx	lr
    .ltorg
