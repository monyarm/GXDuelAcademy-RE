.file "_F_080A553C.S"
.thumb
F_080A553C:
    push	{r4, r5, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r4, #0
    movs	r1, #166
    lsl	r1, r1, #3
    add	r5, r0, r1
.L_loop:
    ldmia	r5!, {r0}
    bl	F_080A8164
    add	r4, #1
    cmp	r4, #2
    bls	.L_loop
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
