.file "_F_080C6748.S"
.thumb
F_080C6748:
    push	{r4, lr}
    ldr	r4, =PdaScreen
    ldrb	r1, [r4, #1]
    movs	r0, #16
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    lsl	r0, r1, #29
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_2
    cmp	r0, #1
    bne	.L_skip_3
    bl	F_080C63C0
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #17
    neg	r0, r0
    ldrb	r1, [r4, #1]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    bl	F_080C62C8
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #17
    neg	r0, r0
    ldrb	r1, [r4, #1]
    b	.L_skip_5
.L_skip_3:
    movs	r0, #17
    neg	r0, r0
.L_skip_5:
    and	r0, r1
    strb	r0, [r4, #1]
    b	.L_skip_4
.L_skip:
    bl	F_080C50C8
    bl	F_080C6604
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    ldrb	r1, [r4, #1]
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    movs	r0, #5
    neg	r0, r0
    and	r0, r1
    strb	r0, [r4, #1]
    bl	F_080C6530
    movs	r0, #0
    bl	F_080E6D88
.L_skip_6:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r2, =PdaScreen
    ldrb	r1, [r2, #1]
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_7
    movs	r0, #4
    orr	r0, r1
    strb	r0, [r2, #1]
    bl	F_080C6530
    movs	r0, #0
    bl	F_080E6D88
.L_skip_7:
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #2
    bl	F_080E6D88
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r2, =PdaScreen
    movs	r0, #16
    ldrb	r1, [r2, #1]
    orr	r0, r1
    movs	r1, #97
    neg	r1, r1
    and	r0, r1
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r2, #1]
    ldr	r0, [r2, #0]
    ldr	r1, =~PdaScreen_unk_0_15_MASK
    and	r0, r1
    str	r0, [r2, #0]
    movs	r0, #0
    strh	r0, [r2, #4]
    movs	r0, #1
    bl	F_080E6D88
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
