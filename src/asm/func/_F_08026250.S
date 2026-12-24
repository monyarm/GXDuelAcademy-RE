.file "_F_08026250.S"
.thumb
F_08026250:
    push	{r4, r5, r6, r7, lr}
    ldr	r1, =duel_phase_steps
    ldr	r0, =UnkRam_02019EE0
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r1, =SysState
    ldr	r0, =0x000001FF
    add	r2, r1, r0
    movs	r0, #127
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    movs	r4, #130
    lsl	r4, r4, #2
    add	r1, r1, r4
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r1, =DuelEngine
    movs	r6, #212
    lsl	r6, r6, #2
    add	r0, r1, r6
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    cmp	r0, #0
    bge	.L_skip_3
    ldr	r7, =0x000005DC
    add	r0, r1, r7
    ldrb	r0, [r0, #0]
    cmp	r0, #1
    bne	.L_skip_3
    ldr	r0, =ActionQueue
    movs	r2, #145
    lsl	r2, r2, #4
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_skip_3
    movs	r3, #209
    lsl	r3, r3, #2
    add	r0, r1, r3
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
    movs	r1, #1
    ldrb	r0, [r0, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r0, =0x0000F042
    bl	QueueDuelCommandNoArgs
.L_skip_3:
    ldr	r1, =DuelState
    movs	r0, #16
    ldrb	r4, [r1, #1]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_4
    movs	r0, #15
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r1, =SysState
    ldr	r6, =0x000001FF
    add	r1, r1, r6
    movs	r0, #128
    ldrb	r7, [r1, #0]
    orr	r0, r7
    strb	r0, [r1, #0]
    bl	RunDuelTimer
.L_skip_4:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_5:
    bl	F_08022868
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r0, =DuelEngine
    movs	r1, #212
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    cmp	r0, #0
    bge	.L_skip_6
    bl	RunReceivedAction
    cmp	r0, #0
    bne	.L_skip_4
.L_skip_6:
    bl	RefreshCardStatsWhenDue
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =SysState
    ldr	r2, =0x000001FF
    add	r0, r0, r2
    movs	r1, #128
    ldrb	r3, [r0, #0]
    orr	r1, r3
    strb	r1, [r0, #0]
    bl	RunDuelTimer
    bl	RunMessageOverDuel
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    cmp	r6, #0
    bne	.L_skip_4
    bl	CheckDuelPhaseValid
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r5, =UnkRam_02019EE0
    ldrh	r4, [r5, #0]
    lsl	r1, r4, #23
    lsr	r0, r1, #24
    cmp	r0, #1
    bls	.L_skip_7
    cmp	r0, #8
    bhi	.L_skip_7
    ldr	r4, =Duelist
    ldr	r0, [r4, #4]
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r7, =DUELIST_SIZE + Duelist_timer
    add	r0, r4, r7
    ldr	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_7
.L_skip_8:
    bl	HandleWinCondition
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r2, =EffectContext
    movs	r0, #241
    lsl	r0, r0, #3
    add	r3, r2, r0
    movs	r1, #1
    add	r0, r1, #0
    ldrb	r7, [r3, #0]
    and	r0, r7
    strb	r0, [r3, #0]
    ldr	r3, =EffectContext_chain + CardChain_unk_241
    add	r0, r2, r3
    strb	r6, [r0, #0]
    ldr	r6, =EffectContext_chain + CardChain_unk_240_0
    add	r3, r2, r6
    add	r0, r1, #0
    ldrb	r7, [r3, #0]
    and	r0, r7
    strb	r0, [r3, #0]
    ldr	r3, =0x000007CC
    add	r0, r2, r3
    ldrb	r6, [r0, #0]
    and	r1, r6
    strb	r1, [r0, #0]
    ldr	r7, =EffectContext_unk_7BC_0
    add	r2, r2, r7
    ldr	r0, [r2, #0]
    ldr	r1, =~EffectContext_unk_7BC_10_MASK
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r0, =0xFFFFFE01
    ldrh	r1, [r5, #0]
    and	r0, r1
    movs	r1, #18
    orr	r0, r1
    strh	r0, [r5, #0]
    ldr	r3, =0x00005634
    add	r2, r4, r3
    ldr	r0, [r2, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r6, =0x00005636
    add	r1, r4, r6
    ldr	r0, =0xFFFF807F
    ldrh	r7, [r1, #0]
    and	r0, r7
    strh	r0, [r1, #0]
    b	.L_skip_4
    .ltorg
.L_skip_7:
    .hword 0xF000
    .hword 0xF8E0, 0x2800   @ str??.w	r2, [r0, #2048]	@ 0x800
    beq	.L_skip_9
    b	.L_skip_4
.L_skip_9:
    bl	F_0806BF38
    cmp	r0, #0
    beq	.L_skip_10
    b	.L_skip_4
.L_skip_10:
    bl	F_0802503C
    add	r4, r0, #0
    cmp	r4, #0
    beq	.L_skip_11
    b	.L_skip_4
.L_skip_11:
    ldr	r5, =UnkRam_02019EE0
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    sub	r0, #2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #6
    bhi	.L_skip_12
    bl	HandleWinCondition
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r2, =EffectContext
    movs	r6, #241
    lsl	r6, r6, #3
    add	r3, r2, r6
    movs	r1, #1
    add	r0, r1, #0
    ldrb	r7, [r3, #0]
    and	r0, r7
    strb	r0, [r3, #0]
    ldr	r3, =EffectContext_chain + CardChain_unk_241
    add	r0, r2, r3
    strb	r4, [r0, #0]
    ldr	r4, =EffectContext_chain + CardChain_unk_240_0
    add	r3, r2, r4
    add	r0, r1, #0
    ldrb	r6, [r3, #0]
    and	r0, r6
    strb	r0, [r3, #0]
    ldr	r7, =0x000007CC
    add	r0, r2, r7
    ldrb	r3, [r0, #0]
    and	r1, r3
    strb	r1, [r0, #0]
    ldr	r4, =EffectContext_unk_7BC_0
    add	r2, r2, r4
    ldr	r0, [r2, #0]
    ldr	r1, =~EffectContext_unk_7BC_10_MASK
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r0, =0xFFFFFE01
    ldrh	r6, [r5, #0]
    and	r0, r6
    movs	r1, #18
    orr	r0, r1
    strh	r0, [r5, #0]
    ldr	r2, =Duelist
    ldr	r7, =0x00005634
    add	r3, r2, r7
    ldr	r0, [r3, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    str	r0, [r3, #0]
    ldr	r0, =0x00005636
    add	r2, r2, r0
    ldr	r0, =0xFFFF807F
    ldrh	r1, [r2, #0]
    and	r0, r1
    b	.L_skip_13
    .ltorg
.L_skip_12:
    ldr	r0, .L_pool_1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    ldr	r2, =SysState
    cmp	r0, #6
    bgt	.L_skip_14
    cmp	r0, #3
    blt	.L_skip_14
    movs	r3, #130
    lsl	r3, r3, #2
    add	r1, r2, r3
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_14
    ldr	r1, =Duelist
    ldr	r4, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r1, r1, r4
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_14
    b	.L_skip_4
.L_skip_14:
    movs	r6, #130
    lsl	r6, r6, #2
    add	r1, r2, r6
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip_15
    bl	IsPracticalExamPassed
    cmp	r0, #0
    beq	.L_skip_15
    ldr	r0, =Duelist
    ldr	r7, =DUELIST_SIZE
    add	r1, r0, r7
    ldr	r0, [r1, #0]
    cmp	r0, #0
    beq	.L_skip_15
    movs	r0, #0
    str	r0, [r1, #0]
    ldr	r0, =str_okay_nits_so_enough_for_the_examination
    bl	ExamDialogueShow
    b	.L_skip_4
.L_pool_1:
    .word UnkRam_02019EE0
    .ltorg
.L_skip_15:
    ldr	r1, =duel_phase_steps
    ldr	r4, =UnkRam_02019EE0
    ldrh	r2, [r4, #0]
    lsl	r0, r2, #23
    lsr	r0, r0, #24
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_16
    b	.L_skip_4
.L_skip_16:
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
    ldr	r2, =Duelist
    ldr	r4, =0x00005634
    add	r3, r2, r4
    ldr	r0, [r3, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    str	r0, [r3, #0]
    ldr	r6, =0x00005636
    add	r2, r2, r6
    ldr	r0, =0xFFFF807F
    ldrh	r7, [r2, #0]
    and	r0, r7
.L_skip_13:
    strh	r0, [r2, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
