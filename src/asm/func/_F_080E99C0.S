.file "_F_080E99C0.S"
.thumb
F_080E99C0:
    push	{r4, r5, lr}
    movs	r5, #0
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
    ldrb	r2, [r3, #23]
    movs	r4, #15
    add	r0, r4, #0
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_2
    ldrb	r2, [r3, #22]
    movs	r0, #240
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    lsr	r1, r2, #4
    sub	r1, #1
    lsl	r1, r1, #4
    add	r0, r4, #0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #22]
    movs	r5, #1
    movs	r0, #0
    bl	F_080E6D88
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    sub	r0, #1
    movs	r1, #15
    and	r0, r1
    movs	r1, #16
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r3, #23]
    movs	r0, #0
    bl	F_080E6D88
.L_skip:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r4, =TimedDuelScreen
    ldrb	r2, [r4, #23]
    lsl	r1, r2, #28
    lsr	r0, r1, #28
    cmp	r0, #3
    bls	.L_skip_4
    ldrb	r2, [r4, #22]
    lsl	r3, r2, #24
    lsr	r1, r3, #28
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    sub	r0, #5
    cmp	r1, r0
    bge	.L_skip_3
    add	r1, #1
    lsl	r1, r1, #4
    movs	r0, #15
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #22]
    movs	r5, #1
    movs	r0, #0
    bl	F_080E6D88
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    lsr	r0, r1, #28
    add	r0, #1
    movs	r1, #15
    and	r0, r1
    movs	r1, #16
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r4, #23]
    movs	r0, #0
    bl	F_080E6D88
.L_skip_3:
    cmp	r5, #0
    beq	.L_skip_5
    bl	F_080EA7DC
.L_skip_5:
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r4, =TimedDuelScreen
    movs	r0, #121
    neg	r0, r0
    ldrb	r1, [r4, #27]
    and	r0, r1
    movs	r1, #24
    orr	r0, r1
    strb	r0, [r4, #27]
    movs	r0, #60
    strh	r0, [r4, #30]
    movs	r0, #0
    bl	F_080EA6E4
    ldrb	r1, [r4, #22]
    lsr	r0, r1, #4
    ldrb	r4, [r4, #23]
    lsl	r2, r4, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	F_080F24A4
    bl	F_080C8A08
    movs	r0, #1
    bl	F_080E6D88
    b	.L_skip_7
    .ltorg
.L_skip_6:
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r2, =TimedDuelScreen
    movs	r0, #121
    neg	r0, r0
    ldrb	r1, [r2, #27]
    and	r0, r1
    movs	r1, #40
    orr	r0, r1
    strb	r0, [r2, #27]
    movs	r0, #60
    strh	r0, [r2, #30]
    sub	r0, #76
    ldrb	r1, [r2, #23]
    and	r0, r1
    movs	r1, #5
    orr	r0, r1
    strb	r0, [r2, #23]
    movs	r0, #0
    bl	F_080EA6E4
    movs	r0, #2
    bl	F_080E6D88
.L_skip_7:
    movs	r0, #1
    bl	F_080EAFB0
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
