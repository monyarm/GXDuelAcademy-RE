.file "_F_08085F1C.S"
.thumb
    ldr	r1, =CardListParams
    movs	r0, #128
    lsl	r0, r0, #5
    ldrh	r1, [r1, #8]
    cmp	r1, r0
    beq	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #1
.L_return:
    bx	lr
