.file "_F_08001A08.S"
.thumb
F_08001A08:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r4, r1, #0
    ldr	r0, =SysState
    movs	r2, #230
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldr	r2, [r0, #0]
    cmp	r2, #0
    beq	.L_return
    ldrh	r0, [r2, #4]
    cmp	r3, r0
    bcs	.L_return
    movs	r0, #172
    mul	r0, r3
    add	r0, #12
    add	r3, r2, r0
    add	r2, r3, #0
    add	r2, #170
    movs	r0, #1
    ldrb	r2, [r2, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_return
    cmp	r1, #0
    beq	.L_skip
    cmp	r1, #2
    bgt	.L_skip_2
.L_skip:
    add	r1, r4, #0
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r1, #3
.L_skip_3:
    add	r0, r3, #0
    add	r0, #168
    strh	r1, [r0, #0]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
