.file "_F_080BDD4C.S"
.thumb
F_080BDD4C:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r1, r0, #0
    cmp	r0, #11
    bhi	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    cmp	r0, #21
    bhi	.L_skip_2
    movs	r0, #1
    b	.L_return
.L_skip_2:
    cmp	r0, #32
    bhi	.L_skip_3
    movs	r0, #2
    b	.L_return
.L_skip_3:
    cmp	r0, #46
    bhi	.L_skip_4
    movs	r0, #3
    b	.L_return
.L_skip_4:
    cmp	r1, #PACK_DOROTHY_S_GIFT
    beq	.L_skip_5
    movs	r0, #5
    b	.L_return
.L_skip_5:
    movs	r0, #4
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
