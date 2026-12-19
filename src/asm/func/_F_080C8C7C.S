.file "_F_080C8C7C.S"
.thumb
F_080C8C7C:
    push	{r4, lr}
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r3, =TimedDuelScreen
    ldrb	r2, [r3, #10]
    movs	r0, #15
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    sub	r0, #1
    movs	r1, #15
    and	r0, r1
    movs	r1, #16
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r3, #10]
    movs	r0, #0
    bl	F_080E6D88
.L_skip:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r3, =TimedDuelScreen
    ldrb	r2, [r3, #10]
    lsl	r1, r2, #28
    lsr	r0, r1, #28
    cmp	r0, #3
    bhi	.L_skip_2
    add	r0, #1
    movs	r1, #15
    and	r0, r1
    movs	r1, #16
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r3, #10]
    movs	r0, #0
    bl	F_080E6D88
.L_skip_2:
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, =TimedDuelScreen
    movs	r1, #32
    ldrb	r2, [r0, #11]
    orr	r1, r2
    strb	r1, [r0, #11]
    ldr	r1, =~TimedDuelScreen_unk_C_6_MASK
    ldrh	r2, [r0, #12]
    and	r1, r2
    strh	r1, [r0, #12]
    b	.L_skip_4
    .ltorg
.L_skip_3:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r4, =TimedDuelScreen
    movs	r0, #61
    neg	r0, r0
    ldrb	r1, [r4, #12]
    and	r0, r1
    movs	r1, #12
    orr	r0, r1
    strb	r0, [r4, #12]
    movs	r0, #60
    strh	r0, [r4, #14]
    movs	r0, #0
    bl	F_080C89AC
    ldrb	r4, [r4, #10]
    lsl	r0, r4, #28
    lsr	r0, r0, #28
    bl	F_080C8A08
    movs	r0, #1
    bl	F_080E6D88
    b	.L_skip_4
    .ltorg
.L_skip_5:
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r2, =TimedDuelScreen
    movs	r0, #61
    neg	r0, r0
    ldrb	r1, [r2, #12]
    and	r0, r1
    movs	r1, #20
    orr	r0, r1
    strb	r0, [r2, #12]
    movs	r0, #60
    strh	r0, [r2, #14]
    sub	r0, #76
    ldrb	r1, [r2, #10]
    and	r0, r1
    movs	r1, #5
    orr	r0, r1
    strb	r0, [r2, #10]
    movs	r0, #0
    bl	F_080C89AC
    movs	r0, #2
    bl	F_080E6D88
.L_skip_4:
    movs	r0, #1
    bl	F_080C9A50
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
