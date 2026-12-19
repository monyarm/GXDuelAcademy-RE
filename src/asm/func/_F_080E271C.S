.file "_F_080E271C.S"
.thumb
F_080E271C:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    ldr	r1, =SysState
    movs	r0, #248
    lsl	r0, r0, #1
    add	r5, r1, r0
    ldrb	r2, [r5, #0]
    lsl	r3, r2, #26
    lsr	r0, r3, #26
    add	r6, r1, #0
    cmp	r0, r4
    ble	.L_skip
    sub	r0, r0, r4
    movs	r1, #63
    and	r0, r1
    movs	r1, #64
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r5, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #64
    neg	r0, r0
    and	r0, r2
    strb	r0, [r5, #0]
.L_skip_2:
    movs	r1, #248
    lsl	r1, r1, #1
    add	r0, r6, r1
    ldrb	r2, [r0, #0]
    movs	r0, #63
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_3
    bl	ClearScreenFade
    movs	r0, #1
    b	.L_return
.L_skip_3:
    ldr	r1, =REG_BLDY
    lsl	r0, r2, #26
    lsr	r0, r0, #26
    strh	r0, [r1, #0]
    sub	r1, #4
    ldr	r2, =0x00003FBF
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
