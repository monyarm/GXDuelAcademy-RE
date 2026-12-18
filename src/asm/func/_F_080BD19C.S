.file "_F_080BD19C.S"
.thumb
F_080BD19C:
    push	{r4, lr}
    ldr	r0, =SysState
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    cmp	r4, #0
    beq	.L_return
    movs	r2, #200
    lsl	r2, r2, #1
    add	r0, r4, r2
    ldrh	r1, [r0, #0]
    sub	r1, #1
    lsl	r1, r1, #2
    movs	r3, #170
    lsl	r3, r3, #1
    add	r0, r4, r3
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    cmp	r1, #0
    beq	.L_skip
    add	r2, #2
    add	r0, r4, r2
    ldrh	r0, [r0, #0]
    bl	CallFunctionBxR1
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r1, #1
.L_skip_2:
    cmp	r1, #1
    bne	.L_skip_3
    movs	r3, #200
    lsl	r3, r3, #1
    add	r0, r4, r3
    movs	r2, #0
    strh	r2, [r0, #0]
    add	r3, #2
    add	r0, r4, r3
    strh	r2, [r0, #0]
    ldr	r0, [r4, #64]
    ldrb	r0, [r0, #0]
    cmp	r0, #35
    bne	.L_skip_4
    movs	r0, #2
    strh	r0, [r4, #20]
    b	.L_skip_3
.L_skip_4:
    strh	r2, [r4, #20]
.L_skip_3:
    add	r0, r1, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
