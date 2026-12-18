.file "_F_080A5E3C.S"
.thumb
F_080A5E3C:
    push	{r4, r5, r6, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r2, #0
    ldr	r3, =0x0000052C
    add	r1, r0, r3
    ldrh	r3, [r1, #0]
    cmp	r2, r3
    bcs	.L_return
    movs	r3, #128
    lsl	r3, r3, #2
    add	r5, r3, #0
    ldr	r3, =0x0000051C
    add	r4, r0, r3
    add	r3, r1, #0
.L_loop:
    ldmia	r4!, {r1}
    ldrh	r0, [r1, #12]
    orr	r0, r5
    strh	r0, [r1, #12]
    add	r2, #1
    ldrh	r0, [r3, #0]
    cmp	r2, r0
    bcc	.L_loop
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
