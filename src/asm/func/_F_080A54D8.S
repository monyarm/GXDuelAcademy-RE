.file "_F_080A54D8.S"
.thumb
F_080A54D8:
    push	{r4, r5, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r2, #0
    ldr	r4, =0x0000FCFF
    movs	r5, #166
    lsl	r5, r5, #3
    add	r3, r0, r5
.L_loop:
    ldmia	r3!, {r1}
    add	r0, r4, #0
    ldrh	r5, [r1, #12]
    and	r0, r5
    strh	r0, [r1, #12]
    add	r2, #1
    cmp	r2, #2
    bls	.L_loop
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
