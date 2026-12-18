.file "_F_080A57F0.S"
.thumb
F_080A57F0:
    push	{r4, r5, r6, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r2, #0
    ldr	r3, =0x0000052C
    add	r1, r0, r3
    ldrh	r6, [r1, #0]
    cmp	r2, r6
    bcs	.L_skip
    ldr	r5, =0x0000FCFF
    sub	r3, #16
    add	r4, r0, r3
    add	r3, r1, #0
.L_loop:
    ldmia	r4!, {r1}
    add	r0, r5, #0
    ldrh	r6, [r1, #12]
    and	r0, r6
    strh	r0, [r1, #12]
    add	r2, #1
    ldrh	r0, [r3, #0]
    cmp	r2, r0
    bcc	.L_loop
.L_skip:
    movs	r0, #1
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
