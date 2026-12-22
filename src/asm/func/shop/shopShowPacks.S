.file "shopShowPacks.S"
.thumb
ShopShowPacks:
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    add	r3, r2, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    cmp	r2, #PACK_COUNT - 1
    bhi	.L_skip
    cmp	r1, #0
    bne	.L_skip_2
    ldr	r1, =shop_string_offsets
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #2
    add	r1, #4
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r1, =shop_string_offsets
    lsl	r0, r3, #1
    add	r0, r0, r3
    lsl	r0, r0, #2
    add	r1, #8
.L_skip_3:
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r1, =shop_strings
    add	r0, r0, r1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    bx	lr
