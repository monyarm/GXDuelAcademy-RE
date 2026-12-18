.file "_F_080BD690.S"
.thumb
F_080BD690:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    ldr	r0, =SysState
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r3, [r0, #0]
    cmp	r3, #0
    beq	.L_return
    lsl	r1, r4, #2
    movs	r6, #170
    lsl	r6, r6, #1
    add	r0, r3, r6
    add	r0, r0, r1
    str	r2, [r0, #0]
    lsl	r1, r4, #1
    movs	r2, #190
    lsl	r2, r2, #1
    add	r0, r3, r2
    add	r0, r0, r1
    add	r1, r5, #1
    strh	r1, [r0, #0]
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
