.file "dialogUpdateAndCheckBusy.S"
.thumb
DialogUpdateAndCheckBusy:
    push	{r4, lr}
    ldr	r0, =SysState
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    cmp	r4, #0
    beq	.L_skip
    ldr	r0, [r4, #64]
    cmp	r0, #0
    bne	.L_skip_2
.L_skip:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r2, =dialogue_steps
    movs	r1, #20
    ldrsh	r0, [r4, r1]
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, [r4, #0]
    movs	r1, #1
    orr	r0, r1
    str	r0, [r4, #0]
    movs	r1, #20
    ldrsh	r0, [r4, r1]
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_4
    movs	r2, #204
    lsl	r2, r2, #1
    add	r1, r4, r2
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldrh	r0, [r4, #20]
    add	r0, #1
    movs	r1, #0
    strh	r0, [r4, #20]
    strh	r1, [r4, #22]
.L_skip_4:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, [r4, #0]
    movs	r1, #2
    neg	r1, r1
    and	r0, r1
    str	r0, [r4, #0]
    ldr	r0, [r4, #4]
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
