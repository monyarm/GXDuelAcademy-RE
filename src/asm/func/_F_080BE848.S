.file "_F_080BE848.S"
.thumb
    push	{r4, lr}
    movs	r4, #0
.L_loop:
    lsr	r3, r4, #31
    add	r3, r4, r3
    asr	r3, r3, #1
    lsl	r2, r3, #1
    sub	r2, r4, r2
    lsl	r0, r2, #6
    add	r0, #8
    lsl	r1, r3, #6
    add	r1, #16
    lsl	r1, r1, #16
    orr	r0, r1
    lsl	r2, r2, #3
    lsl	r3, r3, #8
    add	r2, r2, r3
    ldr	r1, =0x00003410
    add	r2, r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #192
    bl	F_080E2DF4
    add	r4, #1
    cmp	r4, #3
    ble	.L_loop
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
