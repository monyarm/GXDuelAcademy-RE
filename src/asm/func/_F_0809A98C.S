.file "_F_0809A98C.S"
.thumb
    push	{r4, r5, lr}
    add	r5, r0, #0
    ldr	r4, =DuelFieldState + 0x38
    add	r0, r4, #0
    movs	r1, #3
    movs	r2, #1
    bl	F_080E46C0
    neg	r1, r5
    movs	r0, #128
    lsl	r0, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #16
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #2
    bl	F_080E487C
    movs	r4, #0
    movs	r0, #130
    lsl	r0, r0, #2
    sub	r0, r0, r5
    lsl	r5, r0, #16
.L_loop:
    lsl	r0, r4, #5
    orr	r0, r5
    lsl	r2, r4, #2
    movs	r1, #224
    lsl	r1, r1, #1
    add	r2, r2, r1
    movs	r3, #128
    lsl	r3, r3, #3
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #129
    lsl	r1, r1, #7
    bl	F_080E2DF4
    add	r4, #1
    cmp	r4, #7
    ble	.L_loop
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
