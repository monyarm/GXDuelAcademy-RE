.file "_F_080A550C.S"
.thumb
F_080A550C:
    push	{r4, r5, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r2, #0
    add	r1, #36
    add	r4, r1, #0
    movs	r1, #166
    lsl	r1, r1, #3
    add	r3, r0, r1
.L_loop:
    ldmia	r3!, {r1}
    ldrh	r0, [r1, #12]
    orr	r0, r4
    strh	r0, [r1, #12]
    add	r2, #1
    cmp	r2, #2
    bls	.L_loop
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
