.file "_F_080B37DC.S"
.thumb
F_080B37DC:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #15
    add	r4, r0, #4
    ldr	r0, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #11
    and	r0, r1
    movs	r6, #120
    cmp	r0, #0
    bne	.L_skip
    movs	r6, #0
.L_skip:
    lsl	r4, r4, #19
    add	r0, r6, #0
    orr	r0, r4
    movs	r1, #129
    lsl	r1, r1, #7
    movs	r2, #219
    lsl	r2, r2, #5
    bl	AddOamEntry
    movs	r0, #0
    add	r5, r4, #0
.L_loop:
    add	r4, r0, #1
    lsl	r0, r4, #5
    add	r0, r6, r0
    orr	r0, r5
    movs	r1, #129
    lsl	r1, r1, #7
    ldr	r2, =0x00001B61
    bl	AddOamEntry
    add	r0, r4, #0
    cmp	r4, #1
    ble	.L_loop
    add	r0, r4, #1
    lsl	r0, r0, #5
    add	r0, r6, r0
    orr	r0, r5
    ldr	r2, =0x00001B64
    movs	r1, #64
    bl	AddOamEntry
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
