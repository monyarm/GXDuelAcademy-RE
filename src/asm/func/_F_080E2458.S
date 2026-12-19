.file "_F_080E2458.S"
.thumb
F_080E2458:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    ldr	r1, =SysState
    movs	r0, #248
    lsl	r0, r0, #1
    add	r4, r1, r0
    ldrb	r2, [r4, #0]
    lsl	r3, r2, #26
    lsr	r0, r3, #26
    add	r6, r1, #0
    cmp	r0, r5
    ble	.L_skip
    sub	r0, r0, r5
    movs	r1, #63
    and	r0, r1
    movs	r1, #64
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r4, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #64
    neg	r0, r0
    and	r0, r2
    strb	r0, [r4, #0]
.L_skip_2:
    movs	r1, #248
    lsl	r1, r1, #1
    add	r0, r6, r1
    ldrb	r1, [r0, #0]
    movs	r0, #63
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    bl	ClearScreenFade
    movs	r0, #1
    b	.L_return
.L_skip_3:
    ldr	r3, =REG_BLDALPHA
    lsl	r1, r1, #26
    lsr	r2, r1, #26
    add	r1, r2, #0
    movs	r0, #31
    sub	r0, r0, r1
    lsl	r0, r0, #8
    add	r2, r2, r0
    strh	r2, [r3, #0]
    ldr	r0, =REG_BLDCNT
    strh	r7, [r0, #0]
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
