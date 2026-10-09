.file "_F_080EACBC.S"
.thumb
    push	{r4, r5, lr}
    add	r3, r0, #0
    add	r2, r1, #0
    lsl	r3, r3, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    lsr	r4, r3, #16
    movs	r0, #160
    lsl	r0, r0, #12
    add	r3, r3, r0
    lsr	r3, r3, #16
    movs	r0, #184
    add	r1, r3, #0
    bl	F_080EA9E0
    movs	r5, #0
    add	r4, #8
    lsl	r4, r4, #16
.L_loop:
    lsl	r0, r5, #5
    orr	r0, r4
    lsl	r2, r5, #2
    movs	r1, #128
    lsl	r1, r1, #1
    add	r2, r2, r1
    ldr	r3, =0xFFFFF400
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #129
    lsl	r1, r1, #7
    bl	F_080E2DF4
    add	r5, #1
    cmp	r5, #5
    ble	.L_loop
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
