.file "_F_08099668.S"
.thumb
F_08099668:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    add	r4, r1, #0
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_skip
    cmp	r5, #0
    bne	.L_skip_2
.L_skip:
    bl	CheckDuelPhaseValid
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #128
    lsl	r0, r0, #4
    cmp	r5, #0
    beq	.L_skip_3
    movs	r0, #128
    lsl	r0, r0, #5
.L_skip_3:
    add	r3, r0, #0
    cmp	r4, #60
    beq	.L_skip_4
    cmp	r4, #60
    bhi	.L_skip_5
    cmp	r4, #10
    beq	.L_skip_4
    ldr	r6, =DuelFieldState
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    cmp	r4, #180
    beq	.L_skip_4
    movs	r0, #150
    lsl	r0, r0, #1
    ldr	r6, =DuelFieldState
    cmp	r4, r0
    bne	.L_skip_6
.L_skip_4:
    ldr	r2, =DuelFieldState
    add	r0, r3, #0
    ldrh	r1, [r2, #4]
    orr	r0, r1
    strh	r0, [r2, #4]
    lsl	r0, r5, #1
    add	r1, r2, #0
    add	r1, #16
    add	r0, r0, r1
    strh	r4, [r0, #0]
    add	r6, r2, #0
.L_skip_6:
    add	r1, r6, #0
    ldrh	r2, [r1, #4]
    add	r0, r3, #0
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_2
    lsl	r0, r5, #1
    add	r1, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    sub	r0, #10
    cmp	r4, r0
    bls	.L_skip_7
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    add	r0, r2, #0
    bic	r0, r3
    strh	r0, [r6, #4]
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
