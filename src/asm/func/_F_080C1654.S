.file "_F_080C1654.S"
.thumb
F_080C1654:
    push	{r4, r5, lr}
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r2, =CardListData
    lsl	r0, r1, #2
    add	r5, r0, r2
    movs	r0, #0
    bl	GetCardListCard
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r2, =BaseMemoryAddr
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldrh	r1, [r1, #4]
    lsr	r0, r1, #3
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    cmp	r1, #99
    bls	.L_skip
    movs	r1, #99
.L_skip:
    ldr	r5, [r5, #0]
    lsl	r5, r5, #13
    lsr	r5, r5, #24
    ldr	r4, =CardListScreen + 0xC8C
    ldr	r2, =0x000090A8
    add	r0, r2, #0
    strh	r0, [r4, #0]
    add	r4, #2
    add	r0, r4, #0
    movs	r2, #2
    movs	r3, #0
    bl	F_080AD3F4
    add	r4, #62
    ldr	r1, =0x000090A9
    add	r0, r1, #0
    strh	r0, [r4, #0]
    add	r4, #2
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #2
    movs	r3, #0
    bl	F_080AD3F4
    ldr	r0, =SysState
    movs	r2, #242
    lsl	r2, r2, #1
    add	r1, r0, r2
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =F_080AD820+1
    str	r0, [r1, #0]
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
