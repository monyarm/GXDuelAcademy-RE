.file "_F_080E25BC.S"
.thumb
F_080E25BC:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    ldr	r1, =REG_BLDCNT
    ldr	r2, =0x00003FFF
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r1, =SysState
    movs	r0, #248
    lsl	r0, r0, #1
    add	r4, r1, r0
    ldrb	r3, [r4, #0]
    lsl	r2, r3, #26
    lsr	r0, r2, #26
    add	r6, r1, #0
    cmp	r0, #30
    bhi	.L_skip
    add	r1, r0, #0
    add	r1, r1, r5
    movs	r0, #63
    and	r1, r0
    movs	r5, #64
    neg	r5, r5
    add	r2, r5, #0
    and	r2, r3
    orr	r2, r1
    strb	r2, [r4, #0]
    lsl	r0, r2, #26
    lsr	r0, r0, #26
    cmp	r0, #31
    bls	.L_skip
    and	r2, r5
    movs	r0, #31
    orr	r2, r0
    strb	r2, [r4, #0]
.L_skip:
    ldr	r2, =REG_BLDY
    movs	r1, #248
    lsl	r1, r1, #1
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r1, r0, #26
    strh	r1, [r2, #0]
    add	r0, r1, #0
    cmp	r0, #30
    bls	.L_skip_2
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
