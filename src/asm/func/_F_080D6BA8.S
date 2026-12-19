.file "_F_080D6BA8.S"
.thumb
F_080D6BA8:
    push	{r4, r5, lr}
    movs	r4, #0
    movs	r5, #128
.L_loop:
    lsl	r2, r4, #1
    movs	r0, #142
    lsl	r0, r0, #15
    orr	r0, r5
    ldr	r1, =D_097F3838
    add	r2, r2, r1
    ldrh	r2, [r2, #0]
    add	r2, #128
    movs	r3, #136
    lsl	r3, r3, #7
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #64
    bl	AddOamEntry
    add	r5, #12
    add	r4, #1
    cmp	r4, #6
    ble	.L_loop
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
