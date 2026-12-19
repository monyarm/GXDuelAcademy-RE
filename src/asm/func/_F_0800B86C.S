.file "_F_0800B86C.S"
.thumb
F_0800B86C:
    add	r1, r0, #0
    ldr	r2, =CardListData
    ldr	r3, =CardListHalf_unk_70BE_0
    add	r0, r2, r3
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    blt	.L_skip
    movs	r0, #255
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    lsl	r0, r1, #2
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
.L_return:
    bx	lr
    movs	r0, #0
    bx	lr
    movs	r0, #0
    bx	lr
