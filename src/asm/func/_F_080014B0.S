.file "_F_080014B0.S"
.thumb
F_080014B0:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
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
    add	r4, r2, r0
    add	r3, r4, #0
    add	r3, #170
    ldrb	r2, [r3, #0]
    movs	r0, #1
    and	r0, r2
    cmp	r0, #0
    beq	.L_return
    cmp	r1, #1
    bne	.L_skip
    movs	r0, #4
    orr	r0, r2
    strb	r0, [r3, #0]
    ldrh	r2, [r4, #12]
    cmp	r2, #2
    bne	.L_skip_2
    movs	r0, #0
    strh	r0, [r4, #10]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    bl	F_08001D7C
    strh	r0, [r4, #10]
    b	.L_return
.L_skip:
    movs	r0, #5
    neg	r0, r0
    and	r0, r2
    strb	r0, [r3, #0]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
