.file "_F_080C9034.S"
.thumb
F_080C9034:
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
    ldrh	r2, [r3, #10]
    lsl	r1, r2, #20
    lsr	r0, r1, #24
    cmp	r0, #3
    bls	.L_skip
    sub	r0, #4
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #4
    ldr	r1, =~TimedDuelScreen_unk_A_4_MASK
    and	r1, r2
    orr	r1, r0
    strh	r1, [r3, #10]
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
    ldrh	r2, [r3, #10]
    lsl	r1, r2, #20
    lsr	r0, r1, #24
    cmp	r0, #15
    bhi	.L_skip_2
    add	r0, #4
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #4
    ldr	r1, =~TimedDuelScreen_unk_A_4_MASK
    and	r1, r2
    orr	r1, r0
    strh	r1, [r3, #10]
    movs	r0, #0
    bl	F_080E6D88
.L_skip_2:
    ldr	r1, =SysState
    movs	r4, #164
    lsl	r4, r4, #1
    add	r1, r1, r4
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r3, =TimedDuelScreen
    ldrh	r2, [r3, #10]
    movs	r0, #255
    lsl	r0, r0, #4
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_3
    lsl	r0, r2, #20
    lsr	r0, r0, #24
    sub	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #4
    ldr	r1, =~TimedDuelScreen_unk_A_4_MASK
    and	r1, r2
    orr	r1, r0
    strh	r1, [r3, #10]
    movs	r0, #0
    bl	F_080E6D88
.L_skip_3:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r3, =TimedDuelScreen
    ldrh	r2, [r3, #10]
    lsl	r1, r2, #20
    lsr	r0, r1, #24
    cmp	r0, #18
    bhi	.L_skip_4
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #4
    ldr	r1, =~TimedDuelScreen_unk_A_4_MASK
    and	r1, r2
    orr	r1, r0
    strh	r1, [r3, #10]
    movs	r0, #0
    bl	F_080E6D88
.L_skip_4:
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =TimedDuelScreen
    movs	r1, #32
    ldrb	r2, [r0, #11]
    orr	r1, r2
    strb	r1, [r0, #11]
    ldr	r1, =~TimedDuelScreen_unk_C_6_MASK
    ldrh	r4, [r0, #12]
    and	r1, r4
    strh	r1, [r0, #12]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r2, =BaseMemoryAddr
    ldr	r3, =TimedDuelScreen
    ldrb	r0, [r3, #10]
    lsl	r1, r0, #28
    lsr	r1, r1, #28
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #2
    ldrh	r4, [r3, #10]
    lsl	r1, r4, #20
    lsr	r1, r1, #24
    add	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r1, =0x00005E44
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_8
    movs	r0, #16
    ldrb	r2, [r3, #11]
    orr	r0, r2
    movs	r1, #63
    and	r0, r1
    strb	r0, [r3, #11]
    movs	r0, #4
    neg	r0, r0
    ldrb	r4, [r3, #12]
    and	r0, r4
    strb	r0, [r3, #12]
    movs	r0, #1
    bl	F_080E6D88
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #3
    bl	F_080E6D88
    b	.L_skip_6
.L_skip_7:
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r2, =TimedDuelScreen
    movs	r0, #61
    neg	r0, r0
    ldrb	r1, [r2, #12]
    and	r0, r1
    movs	r1, #8
    orr	r0, r1
    strb	r0, [r2, #12]
    movs	r0, #60
    strh	r0, [r2, #14]
    movs	r0, #0
    bl	F_080C89AC
    movs	r0, #2
    bl	F_080E6D88
.L_skip_6:
    movs	r0, #1
    bl	F_080C9AB4
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
