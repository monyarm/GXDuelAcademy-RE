.file "_F_080A5E84.S"
.thumb
F_080A5E84:
    push	{r4, r5, r6, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r4, #0
    ldr	r2, =0x0000052C
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    bcs	.L_return
    ldr	r0, =0x0000051C
    add	r6, r1, r0
    add	r5, r1, r2
.L_loop:
    ldmia	r6!, {r0}
    bl	F_080A8164
    add	r4, #1
    ldrh	r1, [r5, #0]
    cmp	r4, r1
    bcc	.L_loop
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
