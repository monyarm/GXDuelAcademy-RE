.file "_F_08081D3C.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    movs	r5, #0
    movs	r1, #248
    lsl	r1, r1, #1
    add	r0, r0, r1
    lsl	r7, r0, #16
    movs	r6, #129
    lsl	r6, r6, #7
.L_loop:
    lsl	r4, r5, #5
    orr	r4, r7
    lsl	r2, r5, #2
    movs	r0, #128
    lsl	r0, r0, #2
    add	r2, r2, r0
    movs	r1, #224
    lsl	r1, r1, #7
    add	r0, r1, #0
    orr	r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    add	r1, r6, #0
    bl	F_080E2DF4
    add	r0, r4, #0
    add	r1, r6, #0
    ldr	r2, =0x0000A1C0
    bl	F_080E2DF4
    add	r5, #1
    cmp	r5, #7
    ble	.L_loop
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
