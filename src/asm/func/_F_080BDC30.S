.file "_F_080BDC30.S"
.thumb
F_080BDC30:
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    cmp	r2, #47
    bls	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    ldr	r1, =shop_string_offsets
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r1, =shop_strings
    add	r0, r0, r1
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
