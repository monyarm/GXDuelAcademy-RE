.file "_F_080EA084.S"
.thumb
F_080EA084:
    push	{r4, r5, r6, r7, lr}
    movs	r6, #0
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r4, =TimedDuelScreen
    ldrb	r5, [r4, #23]
    lsr	r1, r5, #4
    movs	r3, #15
    add	r0, r3, #0
    ldrb	r2, [r4, #24]
    and	r0, r2
    lsl	r0, r0, #4
    orr	r0, r1
    cmp	r0, #3
    bls	.L_skip
    sub	r2, r0, #4
    lsl	r2, r2, #16
    lsr	r1, r2, #16
    and	r1, r3
    lsl	r1, r1, #4
    add	r0, r3, #0
    and	r0, r5
    orr	r0, r1
    strb	r0, [r4, #23]
    lsr	r2, r2, #20
    and	r2, r3
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #24]
    and	r0, r3
    orr	r0, r2
    strb	r0, [r4, #24]
    movs	r6, #1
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
    beq	.L_skip_2
    ldr	r3, =TimedDuelScreen
    ldrb	r5, [r3, #23]
    lsr	r0, r5, #4
    movs	r4, #15
    add	r1, r4, #0
    ldrb	r2, [r3, #24]
    and	r1, r2
    lsl	r1, r1, #4
    orr	r1, r0
    ldrh	r2, [r3, #24]
    lsl	r0, r2, #20
    lsr	r0, r0, #24
    sub	r0, #4
    cmp	r1, r0
    bge	.L_skip_2
    add	r2, r1, #4
    add	r1, r2, #0
    and	r1, r4
    lsl	r1, r1, #4
    add	r0, r4, #0
    and	r0, r5
    orr	r0, r1
    strb	r0, [r3, #23]
    lsr	r2, r2, #4
    and	r2, r4
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r3, #24]
    and	r0, r1
    orr	r0, r2
    strb	r0, [r3, #24]
    movs	r6, #1
    movs	r0, #0
    bl	F_080E6D88
.L_skip_2:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r4, =TimedDuelScreen
    ldrb	r5, [r4, #23]
    lsr	r1, r5, #4
    movs	r3, #15
    add	r0, r3, #0
    ldrb	r2, [r4, #24]
    and	r0, r2
    lsl	r0, r0, #4
    orr	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    sub	r2, r0, #1
    lsl	r2, r2, #16
    lsr	r1, r2, #16
    and	r1, r3
    lsl	r1, r1, #4
    add	r0, r3, #0
    and	r0, r5
    orr	r0, r1
    strb	r0, [r4, #23]
    lsr	r2, r2, #20
    and	r2, r3
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #24]
    and	r0, r3
    orr	r0, r2
    strb	r0, [r4, #24]
    movs	r6, #1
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
    ldr	r4, =TimedDuelScreen
    ldrb	r5, [r4, #23]
    lsr	r0, r5, #4
    movs	r3, #15
    add	r1, r3, #0
    ldrb	r2, [r4, #24]
    and	r1, r2
    lsl	r1, r1, #4
    orr	r1, r0
    ldrh	r2, [r4, #24]
    lsl	r0, r2, #20
    lsr	r0, r0, #24
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_4
    add	r2, r1, #1
    add	r1, r2, #0
    and	r1, r3
    lsl	r1, r1, #4
    add	r0, r3, #0
    and	r0, r5
    orr	r0, r1
    strb	r0, [r4, #23]
    lsr	r2, r2, #4
    and	r2, r3
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #24]
    and	r0, r3
    orr	r0, r2
    strb	r0, [r4, #24]
    movs	r6, #1
    movs	r0, #0
    bl	F_080E6D88
.L_skip_4:
    cmp	r6, #0
    beq	.L_skip_5
    ldr	r0, =TimedDuelScreen
    ldrb	r2, [r0, #23]
    lsr	r1, r2, #4
    movs	r4, #15
    ldrb	r3, [r0, #24]
    and	r4, r3
    lsl	r4, r4, #4
    orr	r4, r1
    add	r5, r4, #1
    ldrb	r1, [r0, #22]
    lsr	r0, r1, #4
    lsl	r2, r2, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r1, r4, #0
    bl	F_080E971C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r5, #0
    bl	F_080EAD10
.L_skip_5:
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r3, #1
    and	r3, r1
    cmp	r3, #0
    beq	.L_skip_6
    ldr	r5, =lesson_topic_values
    ldr	r6, =TimedDuelScreen
    ldrb	r1, [r6, #22]
    lsr	r0, r1, #4
    ldrb	r4, [r6, #23]
    lsl	r2, r4, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r4, r4, #24
    lsr	r4, r4, #28
    movs	r7, #15
    add	r1, r7, #0
    ldrb	r2, [r6, #24]
    and	r1, r2
    lsl	r1, r1, #4
    orr	r1, r4
    bl	F_080E971C
    lsl	r0, r0, #16
    lsr	r0, r0, #15
.L_loop:
    add	r0, r0, r5
    ldr	r1, =0x0000FFFF
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_7
    ldrb	r1, [r6, #22]
    lsr	r0, r1, #4
    ldrb	r4, [r6, #23]
    lsl	r2, r4, #28
    lsr	r2, r2, #28
    add	r0, r0, r2
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r4, r4, #24
    lsr	r4, r4, #28
    add	r1, r7, #0
    ldrb	r3, [r6, #24]
    and	r1, r3
    lsl	r1, r1, #4
    orr	r1, r4
    bl	F_080E971C
    ldr	r1, =BaseMemoryAddr
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, =0x00005FD4
    add	r0, r0, r1
    movs	r1, #2
    ldrb	r2, [r0, #0]
    orr	r1, r2
    strb	r1, [r0, #0]
    bl	F_080E95CC
    bl	F_080E9654
    movs	r1, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r6, #22]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r6, #22]
    bl	F_080E9768
    movs	r0, #3
    bl	F_080E6D88
    b	.L_skip_8
    .ltorg
.L_skip_7:
    movs	r0, #16
    ldrb	r1, [r6, #25]
    orr	r0, r1
    strb	r0, [r6, #25]
    ldr	r0, =0xFFFFF87F
    ldrh	r2, [r6, #26]
    and	r0, r2
    strh	r0, [r6, #26]
    movs	r0, #1
    bl	F_080E6D88
    b	.L_skip_8
    .ltorg
.L_skip_6:
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r0, =TimedDuelScreen
    movs	r1, #121
    neg	r1, r1
    ldrb	r2, [r0, #27]
    and	r1, r2
    movs	r2, #16
    orr	r1, r2
    strb	r1, [r0, #27]
    strh	r3, [r0, #30]
    bl	F_080EAF8C
    movs	r0, #2
    bl	F_080E6D88
.L_skip_8:
    ldr	r3, =TimedDuelScreen
    movs	r0, #32
    ldrb	r1, [r3, #25]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r2, [r3, #24]
    lsl	r1, r2, #9
    lsr	r1, r1, #23
    add	r1, #1
    ldr	r0, =0x000001FF
    and	r1, r0
    lsl	r1, r1, #14
    ldr	r0, =~TimedDuelScreen_unk_18_14_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #24]
    ldr	r1, =REG_BG3HOFS
    lsl	r0, r0, #9
    lsr	r0, r0, #23
    strh	r0, [r1, #0]
.L_skip_9:
    movs	r0, #1
    bl	F_080EB064
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
