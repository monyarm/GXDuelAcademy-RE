.file "_F_080B19F8.S"
.thumb
F_080B19F8:
    ldr	r0, =CardListScreen
    ldr	r1, =0x00001821
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #26
    lsr	r0, r1, #28
    cmp	r0, #2
    bls	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    lsr	r0, r1, #28
    add	r0, #1
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
