.file "_F_08001DCC.S"
.thumb
F_08001DCC:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r0, =SysState
    movs	r3, #230
    lsl	r3, r3, #1
    add	r0, r0, r3
    ldr	r3, [r0, #0]
    cmp	r3, #0
    beq	.L_return
    ldrh	r0, [r3, #4]
    cmp	r4, r0
    bcs	.L_return
    movs	r0, #172
    mul	r0, r4
    add	r0, #12
    add	r3, r3, r0
    add	r0, r3, #0
    add	r0, #164
    strh	r1, [r0, #0]
    add	r0, #2
    strh	r2, [r0, #0]
    add	r2, r3, #0
    add	r2, #170
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #120
    strh	r0, [r3, #6]
    movs	r0, #80
    strh	r0, [r3, #8]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
