.file "setUpLinkDuel.S"
.thumb
SetUpLinkDuel:
    push	{r4, r5, lr}
    ldr	r0, =SysState
    ldr	r1, =SysState_duel_substep
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    cmp	r0, #21
    bls	.L_skip
    b	.L_case_6
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_11
    .word .L_case_12
.L_case:
    ldr	r0, =LinkMatch
    movs	r1, #8
    bl	FastClearMemory
    ldr	r2, =SysState
    ldr	r3, =SysState_vblank_timer + 0x1
    add	r1, r2, r3
    movs	r0, #127
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
    movs	r0, #255
    lsl	r0, r0, #1
    add	r1, r2, r0
    ldr	r0, =~SysState_vblank_timer_MASK
    ldrh	r3, [r1, #0]
    and	r0, r3
    strh	r0, [r1, #0]
    ldr	r4, =SysState_duel_substep
    add	r2, r2, r4
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =~SysState_duel_substep_MASK
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
.L_case_2:
    bl	ClearDuel
    ldr	r5, =LinkMatch
    movs	r4, #240
    lsl	r4, r4, #2
    add	r0, r4, #0
    ldrh	r1, [r5, #6]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    bl	InitDuelState
.L_skip_2:
    bl	StartDuelLink
    bl	LoadSavedDeck
    movs	r0, #0
    bl	FillDecks
    add	r0, r4, #0
    ldrh	r5, [r5, #6]
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r2, =DuelState
    ldr	r3, =DuelState_setup_step
    add	r2, r2, r3
    movs	r0, #15
    ldrb	r4, [r2, #0]
    and	r0, r4
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r2, #0]
    bl	ChooseDuelSettings
.ifdef REGION_JP
    ldr	r2, =SysState
    ldr	r0, =SysState_duel_substep
.else
    ldr	r2, =SysState
    ldr	r0, =SysState_duel_substep
.endif
    add	r2, r2, r0
    ldr	r0, =~SysState_duel_substep_MASK
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #16
    b	.L_skip_4
    .ltorg
.L_skip_3:
    ldr	r2, =SysState
    ldr	r3, =SysState_duel_substep
    add	r2, r2, r3
    b	.L_skip_5
    .ltorg
.L_case_3:
    bl	StartDuelSetup
    ldr	r2, =DuelState
    ldr	r4, =DuelState_setup_step
    add	r2, r2, r4
    movs	r0, #15
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r2, #0]
.ifdef REGION_JP
    b	.L_skip_3
.else
    ldr	r2, =SysState
    ldr	r3, =SysState_duel_substep
    add	r2, r2, r3
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.endif
    .ltorg
.ifndef REGION_JP
    .ltorg
.endif
.L_case_4:
    bl	ShowDuelSettingPrompt
    cmp	r0, #0
    bne	.L_skip_6
.ifdef REGION_JP
    b	.L_jp
.else
    b	.L_skip_7
.endif
.L_skip_6:
    ldr	r2, =SysState
    ldr	r4, =SysState_duel_substep
    add	r2, r2, r4
.L_skip_5:
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =~SysState_duel_substep_MASK
    and	r0, r3
.L_skip_4:
    orr	r0, r1
    strh	r0, [r2, #0]
.ifdef REGION_JP
    b	.L_jp
.else
    b	.L_skip_7
.endif
    .ltorg
.L_case_5:
    bl	ResetDuelOptions
    ldr	r1, =LinkState
    ldr	r0, =LinkState_sio
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
    ldr	r0, =SysState
    ldr	r1, =SysState_duel_substep
    add	r0, r0, r1
    ldr	r1, =~SysState_duel_substep_MASK
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r2, #40
    b	.L_skip_9
    .ltorg
.L_skip_8:
    ldr	r0, =SysState
    ldr	r3, =SysState_duel_substep
    add	r0, r0, r3
    ldr	r1, =~SysState_duel_substep_MASK
    ldrh	r4, [r0, #0]
    and	r1, r4
    movs	r2, #80
.L_skip_9:
    orr	r1, r2
    strh	r1, [r0, #0]
    bl	ChooseDuelSettings
    b	.L_case_6
    .ltorg
.L_case_7:
    bl	ChooseDuelSettings
    ldr	r0, =DuelEngine
    movs	r1, #211
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    cmp	r0, #0
    blt	.L_skip_10
    b	.L_case_6
.L_skip_10:
    ldr	r0, =0x0000F001
    bl	QueueDuelCommandNoArgs
    movs	r0, #0
    bl	SendPlayerMonsterZones
    b	.L_skip_11
    .ltorg
.L_case_8:
    bl	ChooseDuelSettings
    ldr	r0, =DuelEngine
    ldr	r4, =DuelEngine_unused_34D_0
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_12
    b	.L_case_6
.L_skip_12:
    ldr	r0, =0x0000F011
    bl	QueueDuelCommandNoArgs
    ldr	r2, =SysState
    ldr	r0, =SysState_duel_substep
    add	r2, r2, r0
    b	.L_skip_13
    .ltorg
.L_case_9:
    bl	ChooseDuelSettings
    ldr	r0, =DuelEngine
    ldr	r1, =DuelEngine_fusion_deck_delivered
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    cmp	r0, #0
    blt	.L_skip_11
    b	.L_case_6
.L_skip_11:
    ldr	r2, =SysState
    ldr	r3, =SysState_duel_substep
    add	r2, r2, r3
.L_skip_13:
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =~SysState_duel_substep_MASK
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_case_6
    .ltorg
.L_case_10:
    bl	ChooseDuelSettings
    cmp	r0, #0
    bne	.L_skip_14
    b	.L_case_6
.L_skip_14:
    movs	r0, #1
    bl	FillDecks
    ldr	r1, =LinkMatch
    movs	r0, #240
    lsl	r0, r0, #2
    ldrh	r4, [r1, #6]
    and	r0, r4
    cmp	r0, #0
    bne	.L_pool_47
    ldr	r3, =DuelState
    ldr	r0, =DuelState_setup_step
    add	r2, r3, r0
    movs	r0, #15
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #80
.ifdef REGION_JP
    b	.L_skip_19
.else
    b	.L_skip_15
.endif
    .ltorg
.L_pool_47:
.ifdef REGION_JP
    ldrb	r1, [r1, #6]
    lsl	r0, r1, #26
    lsr	r1, r0, #30
    cmp	r1, #0
    blt	.L_skip_20
    cmp	r1, #1
    ble	.L_jp_4
    b	.L_skip_21
.else
    ldrb	r1, [r1, #6]
    lsl	r0, r1, #26
    lsr	r1, r0, #30
    cmp	r1, #0
    blt	.L_pool_54
    cmp	r1, #1
    bgt	.L_pool_51
    add	r0, r1, #0
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    bl	SetDuelTimers
    b	.L_pool_54
.L_pool_51:
    cmp	r1, #3
    bgt	.L_pool_54
    movs	r0, #225
    lsl	r0, r0, #3
    bl	SetDuelTimers
.L_pool_54:
    ldr	r3, =DuelState
    ldr	r0, =LinkMatch
    ldrh	r0, [r0, #6]
    lsl	r1, r0, #22
    ldr	r4, =DuelState_setup_step
    add	r2, r3, r4
    lsr	r1, r1, #28
    lsl	r1, r1, #4
    movs	r0, #15
    ldrb	r4, [r2, #0]
    and	r0, r4
.L_skip_15:
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r2, #16
    neg	r2, r2
    add	r0, r2, #0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #6
    orr	r0, r1
    strb	r0, [r3, #0]
    ldr	r0, =DuelState_setup_step
    add	r4, r3, r0
    ldrb	r3, [r4, #0]
    lsl	r0, r3, #28
    lsr	r0, r0, #28
    add	r0, #1
    movs	r1, #15
    and	r0, r1
    and	r2, r3
    orr	r2, r0
    strb	r2, [r4, #0]
    b	.L_skip_16
    .ltorg
.endif
.L_case_11:
    bl	ChooseDuelSettings
    ldr	r0, =DuelEngine
    ldr	r1, =DuelEngine_unused_34D_0
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_17
    ldr	r2, =SysState
    ldr	r3, =SysState_duel_substep
    add	r2, r2, r3
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =~SysState_duel_substep_MASK
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_17:
    ldr	r0, =SysState
    movs	r4, #253
    lsl	r4, r4, #1
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    movs	r1, #30
    bl	__umodsi3
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_case_6
    ldr	r0, =0x0000F001
    bl	QueueDuelCommandNoArgs
    b	.L_case_6
    .ltorg
.L_case_12:
    bl	ChooseDuelSettings
    cmp	r0, #0
    beq	.L_case_6
    movs	r0, #1
    bl	FillDecks
    ldr	r1, =LinkMatch
    movs	r0, #240
    lsl	r0, r0, #2
    ldrh	r2, [r1, #6]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_18
    ldr	r3, =DuelState
    ldr	r4, =DuelState_setup_step
    add	r2, r3, r4
    movs	r0, #15
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #80
    b	.L_skip_19
    .ltorg
.L_skip_18:
    ldrb	r1, [r1, #6]
    lsl	r0, r1, #26
    lsr	r1, r0, #30
    cmp	r1, #0
    blt	.L_skip_20
    cmp	r1, #1
    bgt	.L_skip_21
.L_jp_4:
    add	r0, r1, #0
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #3
    bl	SetDuelTimers
    b	.L_skip_20
.L_skip_21:
    cmp	r1, #3
    bgt	.L_skip_20
    movs	r0, #225
    lsl	r0, r0, #3
    bl	SetDuelTimers
.L_skip_20:
    ldr	r3, =DuelState
    ldr	r0, =LinkMatch
    ldrh	r0, [r0, #6]
    lsl	r1, r0, #22
    ldr	r4, =DuelState_setup_step
    add	r2, r3, r4
    lsr	r1, r1, #28
    lsl	r1, r1, #4
    movs	r0, #15
    ldrb	r4, [r2, #0]
    and	r0, r4
.L_skip_19:
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r2, #16
    neg	r2, r2
    add	r0, r2, #0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #6
    orr	r0, r1
    strb	r0, [r3, #0]
    ldr	r0, =DuelState_setup_step
    add	r4, r3, r0
    ldrb	r3, [r4, #0]
    lsl	r0, r3, #28
    lsr	r0, r0, #28
    add	r0, #1
    movs	r1, #15
    and	r0, r1
    and	r2, r3
    orr	r2, r0
    strb	r2, [r4, #0]
.ifdef REGION_JP
    movs	r0, #1
    b	.L_return
.else
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.endif
    .ltorg
.L_case_6:
    ldr	r4, =SysState
    movs	r1, #224
    lsl	r1, r1, #1
    add	r0, r4, r1
    ldr	r1, [r0, #0]
.ifdef REGION_JP
    ldr	r2, =LinkQueue_connection_lost
    add	r1, r1, r2
    movs	r0, #1
.else
    ldr	r2, =LinkQueue_connection_lost
    add	r1, r1, r2
    movs	r5, #1
    add	r0, r5, #0
.endif
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_22
    ldr	r0, =0x0000EC10
    bl	TestDuelOptionResult
    cmp	r0, #0
.ifdef REGION_JP
    beq	.L_jp
.else
    beq	.L_skip_23
.endif
.L_skip_22:
    movs	r3, #138
    lsl	r3, r3, #2
    add	r2, r4, r3
.ifndef REGION_JP
    b	.L_skip_24
    .ltorg
.L_skip_23:
    ldr	r1, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_link_lost
    add	r1, r1, r0
    add	r0, r5, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_25
.L_skip_7:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_25:
    movs	r1, #138
    lsl	r1, r1, #2
    add	r2, r4, r1
.endif
.L_skip_24:
    ldr	r0, [r2, #0]
    ldr	r1, =~SysState_duel_step_MASK
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #4
    orr	r0, r1
    str	r0, [r2, #0]
.L_skip_16:
    movs	r0, #1
.ifdef REGION_JP
    b	.L_return
    .ltorg
.L_jp:
    movs	r0, #0
.endif
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
.ifndef REGION_JP
    .ltorg
.endif
