.file "isOccultDuelist.S"
.thumb
IsOccultDuelist:
    lsr	r2, r0, #4
    movs	r1, #15
    and	r1, r0
    movs	r0, #128
    lsl	r0, r0, #9
    lsl	r0, r1
    lsr	r0, r0, #16
    ldr	r1, =BaseMemoryAddr
    lsl	r2, r2, #1
    ldr	r3, =0x00005B08
    add	r1, r1, r3
    add	r2, r2, r1
    ldrh	r2, [r2, #0]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #1
.L_return:
    bx	lr
