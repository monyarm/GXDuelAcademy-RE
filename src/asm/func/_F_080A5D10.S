.file "_F_080A5D10.S"
.thumb
F_080A5D10:
    push	{r4, r5, r6, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r6, [r0, #0]
    movs	r4, #0
    movs	r2, #160
    lsl	r2, r2, #3
    add	r5, r6, r2
.L_loop:
    ldmia	r5!, {r0}
    bl	F_080A8164
    add	r4, #1
    cmp	r4, #6
    bls	.L_loop
    ldr	r1, =0x00000544
    add	r0, r6, r1
    movs	r1, #9
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #17
    neg	r2, r2
    and	r1, r2
    strb	r1, [r0, #0]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
