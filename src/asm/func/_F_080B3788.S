.file "_F_080B3788.S"
.thumb
F_080B3788:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #15
    add	r4, #4
    lsl	r0, r4, #19
    movs	r1, #129
    lsl	r1, r1, #7
    movs	r2, #219
    lsl	r2, r2, #5
    bl	AddOamEntry
    movs	r0, #0
    lsl	r6, r4, #19
    add	r5, r6, #0
.L_loop:
    add	r4, r0, #1
    lsl	r0, r4, #5
    orr	r0, r5
    movs	r1, #129
    lsl	r1, r1, #7
    ldr	r2, =0x00001B61
    bl	AddOamEntry
    add	r0, r4, #0
    cmp	r4, #5
    ble	.L_loop
    add	r0, r4, #1
    lsl	r0, r0, #5
    orr	r0, r6
    movs	r1, #128
    lsl	r1, r1, #8
    ldr	r2, =0x00001B65
    bl	AddOamEntry
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
