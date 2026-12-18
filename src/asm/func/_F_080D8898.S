.file "_F_080D8898.S"
.thumb
F_080D8898:
    ldr	r0, =ShopState
    add	r3, r0, #0
    add	r3, #118
    ldrb	r0, [r3, #0]
    lsl	r2, r0, #30
    lsr	r1, r2, #30
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    cmp	r1, #1
    beq	.L_skip_2
    cmp	r1, #3
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldrh	r2, [r3, #0]
    lsr	r0, r2, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #8
    movs	r1, #128
    lsl	r1, r1, #11
    add	r0, r0, r1
    lsr	r1, r0, #16
    cmp	r1, #143
    bls	.L_skip_5
    ldr	r0, =0xFFFFFC03
    and	r0, r2
    movs	r2, #144
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r3, #0]
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    b	.L_skip_6
    .ltorg
.L_skip_3:
    ldrh	r2, [r3, #0]
    lsr	r0, r2, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #8
    ldr	r1, =0xFFFC0000
    add	r0, r0, r1
    lsr	r1, r0, #16
    cmp	r1, #24
    bls	.L_skip_7
.L_skip_5:
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, [pc, #20]
    and	r0, r2
    movs	r1, #96
    orr	r0, r1
    strh	r0, [r3, #0]
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r3, #0]
    and	r0, r2
.L_skip_6:
    strb	r0, [r3, #0]
.L_skip_4:
    movs	r0, #1
    b	.L_return
    .hword 0xFC03, 0xFFFF   @ stc2	15, cr15, [r3], {255}	@ 0xff
.L_skip:
    movs	r0, #0
.L_return:
    bx	lr
