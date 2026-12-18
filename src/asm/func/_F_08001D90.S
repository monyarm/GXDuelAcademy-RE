.file "_F_08001D90.S"
.thumb
F_08001D90:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    add	r4, r1, #0
    lsl	r2, r2, #16
    lsr	r6, r2, #16
    ldr	r0, =SysState
    movs	r1, #230
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r5, [r0, #0]
    sub	r1, #20
    add	r0, r5, #0
    bl	CallsFastClearMemory
    cmp	r4, #1
    bcs	.L_skip
    movs	r4, #1
.L_skip:
    cmp	r4, #2
    bls	.L_skip_2
    movs	r4, #2
.L_skip_2:
    strh	r4, [r5, #4]
    strh	r6, [r5, #6]
    movs	r0, #16
    strh	r0, [r5, #10]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
