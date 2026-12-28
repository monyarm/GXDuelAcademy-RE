.file "screenRouterDispatch.S"
.thumb
ScreenRouterDispatch:
    push	{r4, r5, r6, lr}
    ldr	r1, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_link_lost
    add	r1, r1, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =SysState
    ldr	r2, =SysState_duel_substep
    add	r1, r0, r2
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #22
    lsr	r1, r1, #24
    add	r6, r0, #0
    cmp	r1, #6
    bls	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    lsl	r0, r1, #2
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
    .word .L_case_7
.L_case:
    movs	r4, #0
    ldr	r0, =LinkMatch
    ldrb	r1, [r0, #6]
    lsl	r3, r1, #30
    movs	r2, #0
    add	r5, r0, #0
    cmp	r3, #0
    beq	.L_skip_4
    add	r1, r5, #0
.L_loop:
    ldrh	r0, [r1, #0]
    cmp	r0, #1
    beq	.L_skip_5
    cmp	r0, #2
    beq	.L_skip_6
    b	.L_skip_7
    .ltorg
.L_skip_5:
    add	r2, #1
    b	.L_skip_7
.L_skip_6:
    sub	r2, #1
.L_skip_7:
    add	r1, #2
    add	r4, #1
    lsr	r0, r3, #30
    cmp	r4, r0
    blt	.L_loop
.L_skip_4:
    ldr	r0, =SysState_duel_kind + 0x1
    add	r3, r6, r0
    movs	r4, #31
    add	r1, r4, #0
    ldrb	r0, [r3, #0]
    and	r1, r0
    movs	r0, #96
    orr	r1, r0
    strb	r1, [r3, #0]
    cmp	r2, #0
    ble	.L_skip_8
    and	r1, r4
    movs	r0, #32
    orr	r1, r0
    strb	r1, [r3, #0]
.L_skip_8:
    cmp	r2, #0
    bge	.L_skip_9
    add	r0, r4, #0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r3, #0]
.L_skip_9:
    movs	r3, #0
    cmp	r2, #1
    ble	.L_skip_10
    movs	r3, #1
.L_skip_10:
    movs	r0, #1
    neg	r0, r0
    cmp	r2, r0
    bge	.L_skip_11
    movs	r3, #1
.L_skip_11:
    ldrb	r0, [r5, #6]
    lsl	r1, r0, #30
    lsl	r0, r0, #28
    lsr	r1, r1, #30
    lsr	r0, r0, #30
    cmp	r1, r0
    bne	.L_skip_12
    movs	r3, #1
.L_skip_12:
    cmp	r3, #0
    beq	.L_skip_13
    bl	TurnOffDuelDisplayStep
    bl	LeaveLinkDuel
    b	.L_skip_2
    .ltorg
.L_skip_13:
    ldr	r0, =0x0000F00A
    bl	QueueDuelCommandNoArgs
    ldr	r2, =SysState_duel_substep
    add	r3, r6, r2
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =~SysState_duel_substep_MASK
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
.L_loop_2:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_case_2:
    ldr	r0, =0x0000F00A
    bl	QueueDuelCommandNoArgs
    bl	OpenSideDeckEditor
    ldr	r1, =DuelState
    movs	r0, #63
    ldrb	r3, [r1, #31]
    and	r0, r3
    strb	r0, [r1, #31]
    add	r1, #32
    movs	r0, #4
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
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
    b	.L_skip_14
    .ltorg
.L_case_3:
    ldr	r0, =DuelEngine
    movs	r1, #211
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_loop_2
    ldr	r0, =DuelState
    ldrb	r3, [r0, #31]
    lsr	r2, r3, #6
    add	r0, #32
    movs	r1, #3
    ldrb	r0, [r0, #0]
    and	r1, r0
    lsl	r0, r1, #2
    orr	r0, r2
    cmp	r0, #4
    bhi	.L_loop_2
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_2:
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
    .word .L_case_12
.L_case_8:
    bl	FadeInCardList
    b	.L_skip_15
.L_case_9:
    bl	RunDeckListFrame
    b	.L_skip_15
.L_case_10:
    bl	FadeOutCardList
    b	.L_skip_15
.L_case_11:
    bl	CloseCardList
.L_skip_15:
    cmp	r0, #0
    beq	.L_loop_2
    ldr	r4, =DuelState
    ldrb	r6, [r4, #31]
    lsr	r0, r6, #6
    add	r5, r4, #0
    add	r5, #32
    movs	r3, #3
    add	r1, r3, #0
    ldrb	r2, [r5, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    add	r2, r1, #0
    and	r2, r3
    lsl	r2, r2, #6
    movs	r0, #63
    and	r0, r6
    orr	r0, r2
    strb	r0, [r4, #31]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #4
    neg	r0, r0
    ldrb	r3, [r5, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r5, #0]
    b	.L_loop_2
    .ltorg
.L_case_12:
    ldr	r0, =0x0000F00B
    bl	QueueDuelCommandNoArgs
    ldr	r2, =SysState
    ldr	r0, =SysState_duel_substep
    add	r2, r2, r0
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
    b	.L_loop_2
    .ltorg
.L_case_4:
    bl	InitDuelState
    bl	StartDuelSetup
    ldr	r2, =DuelState
    ldr	r1, =DuelState_setup_step
    add	r2, r2, r1
    movs	r0, #15
    ldrb	r3, [r2, #0]
    and	r0, r3
    movs	r1, #192
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =SysState
    ldr	r0, =SysState_duel_substep
    add	r2, r2, r0
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =~SysState_duel_substep_MASK
    and	r0, r3
    b	.L_skip_14
    .ltorg
.L_case_5:
    bl	ShowDuelSettingPrompt
    cmp	r0, #0
    bne	.L_skip_16
    b	.L_loop_2
.L_skip_16:
    ldr	r2, =SysState
    ldr	r1, =SysState_duel_substep
    add	r2, r2, r1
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
    b	.L_loop_2
    .ltorg
.L_case_6:
    bl	ChooseDuelSettings
    ldr	r0, =DuelEngine
    movs	r2, #211
    lsl	r2, r2, #2
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    cmp	r0, #0
    blt	.L_skip_17
    b	.L_loop_2
.L_skip_17:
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
    b	.L_loop_2
    .ltorg
.L_case_7:
    bl	ChooseDuelSettings
    ldr	r0, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unused_1F_0
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #5
    cmp	r0, #2
    beq	.L_skip_18
    cmp	r0, #2
    bgt	.L_skip_19
    cmp	r0, #1
    beq	.L_skip_20
    b	.L_skip_21
    .ltorg
.L_skip_19:
    cmp	r0, #3
    beq	.L_skip_22
    b	.L_skip_21
.L_skip_20:
    ldr	r0, =LinkMatch
    ldr	r1, =0xFFFFFC3F
    ldrh	r2, [r0, #6]
    and	r1, r2
    movs	r3, #176
    lsl	r3, r3, #2
    b	.L_skip_23
    .ltorg
.L_skip_18:
    ldr	r0, =LinkMatch
    ldr	r1, =0xFFFFFC3F
    ldrh	r2, [r0, #6]
    and	r1, r2
    movs	r3, #160
    lsl	r3, r3, #2
    b	.L_skip_23
    .ltorg
.L_skip_22:
    ldr	r1, =LinkState
    ldr	r0, =LinkState_sio
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_24
    ldr	r0, =LinkMatch
    ldr	r1, =0xFFFFFC3F
    ldrh	r2, [r0, #6]
    and	r1, r2
    movs	r3, #128
    lsl	r3, r3, #2
    b	.L_skip_23
    .ltorg
.L_skip_24:
    ldr	r0, =LinkMatch
    ldr	r1, =0xFFFFFC3F
    ldrh	r2, [r0, #6]
    and	r1, r2
    movs	r3, #144
    lsl	r3, r3, #2
.L_skip_23:
    add	r2, r3, #0
    orr	r1, r2
    strh	r1, [r0, #6]
.L_skip_21:
    ldr	r2, =SysState
    movs	r0, #138
    lsl	r0, r0, #2
    add	r3, r2, r0
    ldr	r0, [r3, #0]
    ldr	r1, =~SysState_duel_step_MASK
    and	r0, r1
    str	r0, [r3, #0]
    ldr	r1, =SysState_duel_substep
    add	r2, r2, r1
    ldr	r0, =~SysState_duel_substep_MASK
    ldrh	r3, [r2, #0]
    and	r0, r3
    movs	r1, #4
.L_skip_14:
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_loop_2
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
