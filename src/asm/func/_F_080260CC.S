.file "_F_080260CC.S"
.thumb
F_080260CC:
    push	{r4, r5, lr}
    ldr	r2, =DuelEngine
    movs	r1, #212
    lsl	r1, r1, #2
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    cmp	r0, #0
    bge	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r1, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r1, r1, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldr	r0, =UnkRam_02019EE0
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    cmp	r0, #6
    ble	.L_skip_5
    b	.L_skip_2
.L_skip_5:
    cmp	r0, #3
    bge	.L_skip_6
    b	.L_skip_2
.L_skip_6:
    ldr	r1, =EffectContext
    ldr	r2, =0x000007CA
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_7
    sub	r2, #14
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    movs	r1, #255
    lsl	r1, r1, #10
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_7
    bl	F_0802F9C4
    cmp	r0, #0
    beq	.L_skip_7
.L_loop:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_7:
    ldr	r0, =Duelist
    ldr	r1, =0x00005628
    add	r5, r0, r1
    ldrb	r2, [r5, #0]
    movs	r0, #1
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r0, =DuelEngine
    ldr	r1, =0x0000034F
    add	r4, r0, r1
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_skip_9
    bl	RefreshAllCardStats
    ldr	r1, =DuelFieldState
    ldr	r0, =0x0000FFFD
    ldrh	r2, [r1, #4]
    and	r0, r2
    strh	r0, [r1, #4]
    ldr	r0, =0x0000F008
    bl	QueueDuelCommandNoArgs
    movs	r0, #32
    ldrb	r1, [r4, #0]
    orr	r0, r1
    movs	r1, #65
    neg	r1, r1
    b	.L_skip_10
    .ltorg
.L_skip_9:
    lsl	r0, r1, #25
    cmp	r0, #0
    bge	.L_loop
    movs	r0, #33
    neg	r0, r0
    and	r0, r1
    movs	r1, #65
    neg	r1, r1
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #2
    neg	r0, r0
    and	r0, r2
    b	.L_skip_11
.L_skip_8:
    bl	RefreshAllCardStats
    ldr	r0, =DuelFieldState
    ldr	r1, =0x0000FFFD
    ldrh	r2, [r0, #4]
    and	r1, r2
    strh	r1, [r0, #4]
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r5, #0]
    and	r0, r1
.L_skip_11:
    strb	r0, [r5, #0]
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =0x0000034F
    add	r4, r2, r0
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_2
    bl	RefreshAllCardStats
    ldr	r1, =DuelFieldState
    ldr	r0, =0x0000FFFD
    ldrh	r2, [r1, #4]
    and	r0, r2
    strh	r0, [r1, #4]
    ldr	r0, =0x0000F009
    bl	QueueDuelCommandNoArgs
    movs	r0, #33
    neg	r0, r0
    ldrb	r1, [r4, #0]
.L_skip_10:
    and	r0, r1
    strb	r0, [r4, #0]
    b	.L_loop
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
