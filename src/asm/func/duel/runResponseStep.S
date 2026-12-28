.file "runResponseStep.S"
.thumb
RunResponseStep:
    push	{r4, r5, r6, lr}
    ldr	r4, =0xFFFFFE00
    add	sp, r4
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r1, =EffectContext
    ldr	r0, =EffectContext_unused_7BC_0
    add	r3, r1, r0
    ldr	r2, [r3, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    add	r6, r1, #0
    cmp	r0, #101
    beq	.L_skip
    cmp	r0, #101
    bgt	.L_skip_2
    cmp	r0, #5
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    cmp	r0, #5
    bgt	.L_skip_5
    cmp	r0, #2
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    cmp	r0, #2
    bgt	.L_skip_8
    cmp	r0, #1
    beq	.L_skip
    b	.L_skip_9
    .ltorg
.L_skip_8:
    cmp	r0, #3
    bne	.L_skip_10
    b	.L_skip_11
.L_skip_10:
    cmp	r0, #4
    bne	.L_skip_12
    b	.L_skip_13
.L_skip_12:
    b	.L_skip_9
.L_skip_5:
    cmp	r0, #11
    bne	.L_skip_14
    b	.L_skip_15
.L_skip_14:
    cmp	r0, #11
    bgt	.L_skip_16
    cmp	r0, #6
    bne	.L_skip_17
    b	.L_skip_18
.L_skip_17:
    b	.L_skip_9
.L_skip_16:
    cmp	r0, #12
    bne	.L_skip_19
    b	.L_skip_20
.L_skip_19:
    cmp	r0, #21
    bne	.L_skip_21
    b	.L_skip_22
.L_skip_21:
    b	.L_skip_9
.L_skip_2:
    cmp	r0, #106
    bne	.L_skip_23
    b	.L_skip_18
.L_skip_23:
    cmp	r0, #106
    bgt	.L_skip_24
    cmp	r0, #103
    bne	.L_skip_25
    b	.L_skip_11
.L_skip_25:
    cmp	r0, #103
    bge	.L_skip_26
    b	.L_skip_7
.L_skip_26:
    cmp	r0, #104
    bne	.L_skip_27
    b	.L_skip_13
.L_skip_27:
    cmp	r0, #105
    bne	.L_skip_28
    b	.L_skip_4
.L_skip_28:
    b	.L_skip_9
.L_skip_24:
    cmp	r0, #112
    bne	.L_skip_29
    b	.L_skip_20
.L_skip_29:
    cmp	r0, #112
    bgt	.L_skip_30
    cmp	r0, #111
    bne	.L_skip_31
    b	.L_skip_15
.L_skip_31:
    b	.L_skip_9
.L_skip_30:
    cmp	r0, #121
    bne	.L_skip_32
    b	.L_skip_22
.L_skip_32:
    cmp	r0, #200
    beq	.L_skip_33
    b	.L_skip_9
.L_skip_33:
    ldr	r1, =MonsterRecord
    add	r1, #94
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_34
    ldr	r0, =~EffectContext_respond_step_MASK
    and	r0, r2
    movs	r1, #128
    lsl	r1, r1, #3
    b	.L_skip_35
    .ltorg
.L_skip:
    cmp	r5, #0
    beq	.L_skip_36
    ldr	r4, =EffectContext + EffectContext_respond_to + 0x18
    add	r0, r4, #0
    sub	r0, #24
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    add	r0, r4, #0
    movs	r2, #1
    bl	HasCardThatCanRespond
    cmp	r0, #0
    beq	.L_skip_37
    ldr	r2, [r4, #24]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =~EffectContext_respond_step_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #24]
.L_skip_34:
    movs	r0, #0
    b	.L_skip_38
    .ltorg
.L_skip_36:
.ifdef REGION_JP
    ldr	r4, =EffectContext + EffectContext_respond_to
.else
    ldr	r4, =EffectContext + EffectContext_respond_to
.endif
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    add	r0, r4, #0
    movs	r2, #0
    bl	HasCardThatCanRespond
    cmp	r0, #0
    beq	.L_skip_37
    ldr	r2, [r4, #48]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =~EffectContext_respond_step_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #48]
    b	.L_skip_34
.ifndef REGION_JP
    .ltorg
.endif
    .ltorg
.L_skip_37:
    movs	r3, #1
    ldr	r2, =EffectContext
    ldr	r1, =EffectContext_unused_7BC_0
    add	r0, r2, r1
    ldr	r1, [r0, #0]
    movs	r0, #255
    lsl	r0, r0, #10
    and	r1, r0
    movs	r0, #128
    lsl	r0, r0, #3
    add	r6, r2, #0
    cmp	r1, r0
    bne	.L_skip_39
    ldr	r2, =EffectContext_respond_to
    add	r1, r6, r2
    ldr	r0, [r1, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    cmp	r0, #4
    bgt	.L_skip_40
    cmp	r0, #3
    blt	.L_skip_40
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_40
    neg	r0, r5
    orr	r0, r5
    lsr	r3, r0, #31
.L_skip_40:
    cmp	r3, #0
    beq	.L_skip_39
    ldr	r3, =EffectContext_unused_7BC_0
    add	r2, r6, r3
    ldr	r0, [r2, #0]
    ldr	r1, =~EffectContext_respond_step_MASK
    and	r0, r1
    movs	r1, #202
    lsl	r1, r1, #9
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r0, =EffectContext_respond_to
    add	r3, r6, r0
    b	.L_skip_41
    .ltorg
.L_skip_39:
    ldr	r1, =EffectContext_respond_to
    add	r0, r6, r1
    b	.L_skip_42
.ifdef REGION_JP
    .ltorg
.else
    .ltorg
.endif
.L_skip_7:
    ldr	r2, =EffectContext_respond_to
    add	r1, r6, r2
    movs	r0, #1
    ldrb	r3, [r1, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_43
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_44
    ldr	r1, =EffectContext_unused_7BC_0
    add	r3, r6, r1
    ldr	r2, [r3, #0]
    lsr	r0, r2, #10
    lsl	r0, r0, #24
    lsr	r0, r0, #8
    movs	r1, #144
    lsl	r1, r1, #12
    b	.L_skip_45
    .ltorg
.L_skip_44:
    ldr	r2, =EffectContext_unused_7BC_0
    add	r3, r6, r2
    ldr	r2, [r3, #0]
    lsr	r0, r2, #10
    lsl	r0, r0, #24
    lsr	r0, r0, #8
    movs	r1, #152
    lsl	r1, r1, #13
.L_skip_45:
    add	r0, r0, r1
    lsr	r0, r0, #16
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #10
    ldr	r1, =~EffectContext_respond_step_MASK
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #0]
    b	.L_skip_34
    .ltorg
.L_skip_43:
    cmp	r5, #0
    beq	.L_skip_46
    ldr	r4, =card_stats
    ldr	r3, =Duelist
    ldr	r2, =EffectContext_respond_to + CardEffectArgs_SIZE
    add	r0, r6, r2
    ldrh	r0, [r0, #0]
    lsl	r5, r0, #23
    lsr	r1, r5, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_47
    ldr	r4, =str_the_effect_of_5_s_7_has_activated_will_y
    b	.L_skip_48
    .ltorg
.L_skip_47:
    ldr	r4, =str_5_s_7_has_activated_will_you_chain
.L_skip_48:
    lsr	r0, r5, #24
    bl	GetCardName
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    b	.L_skip_49
    .ltorg
.L_skip_46:
    add	r0, r1, #0
    mov	r1, sp
    bl	DescribeEvent
.L_skip_49:
    mov	r0, sp
    bl	AskYesOrNoQuestion
    ldr	r2, =EffectContext
    ldr	r3, =EffectContext_unused_7BC_0
    add	r2, r2, r3
    b	.L_skip_50
    .ltorg
.L_skip_11:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_51
    movs	r2, #1
    ldr	r3, =EffectContext_unused_7BC_0
    add	r0, r6, r3
    ldr	r0, [r0, #0]
    movs	r1, #255
    lsl	r1, r1, #10
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #4
    cmp	r0, r1
    beq	.L_skip_52
    b	.L_skip_9
.L_skip_52:
    ldr	r0, =EffectContext_respond_to
    add	r1, r6, r0
    add	r0, r2, #0
    ldrb	r3, [r1, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_53
    ldr	r0, [r1, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    cmp	r0, #4
    bgt	.L_skip_53
    cmp	r0, #3
    blt	.L_skip_53
    movs	r2, #0
.L_skip_53:
    cmp	r2, #0
    bne	.L_skip_54
    b	.L_skip_9
.L_skip_54:
    ldr	r0, =EffectContext_unused_7BC_0
    add	r2, r6, r0
    ldr	r0, [r2, #0]
    ldr	r1, =~EffectContext_respond_step_MASK
    and	r0, r1
    movs	r1, #202
    lsl	r1, r1, #9
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r1, =EffectContext_respond_to
    add	r3, r6, r1
    b	.L_skip_41
    .ltorg
.L_skip_51:
    ldr	r0, =str_select_spell_trap_card_to_activate
    bl	AskQuestion
    ldr	r2, =EffectContext
    ldr	r3, =EffectContext_unused_7BC_0
    add	r2, r2, r3
    b	.L_skip_50
.ifndef REGION_JP
    .ltorg
.endif
    .ltorg
.L_skip_13:
    cmp	r5, #0
    beq	.L_skip_55
    ldr	r1, =EffectContext + EffectContext_respond_to + 0x18
    movs	r0, #9
    b	.L_skip_56
    .ltorg
.L_skip_55:
    ldr	r1, =EffectContext + EffectContext_respond_to
    movs	r0, #5
.L_skip_56:
    bl	RunFieldCommands
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_57
    cmp	r0, #2
    beq	.L_skip_58
    b	.L_skip_34
.L_skip_58:
    ldr	r2, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_command_running
    add	r1, r2, r0
    movs	r0, #1
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    ldr	r0, =TargetSelect - Duelist + TargetSelect_picked_location
    add	r3, r2, r0
    ldr	r0, [r3, #0]
    ldr	r1, =~TargetSelect_command_step_MASK
    and	r0, r1
    str	r0, [r3, #0]
    ldr	r1, =TargetSelect - Duelist + TargetSelect_summon_cost_step
    add	r2, r2, r1
    movs	r0, #31
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    ldr	r0, =~TargetSelect_summon_cost_paid_MASK
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r2, =EffectContext
    ldr	r3, =EffectContext_unused_7BC_0
    add	r2, r2, r3
    ldr	r3, [r2, #0]
    lsl	r1, r3, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =~EffectContext_respond_step_MASK
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r0, =DuelState
    ldrh	r0, [r0, #24]
    lsl	r0, r0, #23
    lsr	r0, r0, #28
    cmp	r0, #7
    beq	.L_skip_59
    b	.L_skip_34
.L_skip_59:
    cmp	r5, #0
    bne	.L_skip_60
    b	.L_skip_34
.L_skip_60:
    movs	r0, #38
    bl	QueueAction
    b	.L_skip_34
    .ltorg
.L_skip_57:
    ldr	r2, =EffectContext
    ldr	r0, =EffectContext_unused_7BC_0
    add	r2, r2, r0
    ldr	r3, [r2, #0]
    lsr	r0, r3, #10
    lsl	r0, r0, #24
    lsr	r0, r0, #8
    ldr	r1, =0xFFFE0000
    add	r0, r0, r1
    lsr	r0, r0, #16
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #10
    ldr	r1, =~EffectContext_respond_step_MASK
    and	r1, r3
    orr	r1, r0
    str	r1, [r2, #0]
    b	.L_skip_34
    .ltorg
.L_skip_4:
    ldr	r1, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_command_running
    add	r1, r1, r2
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_61
    bl	RunCardCommand
    b	.L_skip_34
.ifndef REGION_JP
    .ltorg
.endif
    .ltorg
.L_skip_61:
    ldr	r0, =EffectContext_unused_7BC_0
    add	r3, r6, r0
    ldr	r2, [r3, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =~EffectContext_respond_step_MASK
    and	r0, r2
.L_skip_35:
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_skip_34
    .ltorg
.L_skip_18:
    ldr	r1, =EffectContext_respond_to
    add	r0, r6, r1
    b	.L_skip_42
.ifdef REGION_JP
    .ltorg
.else
    .ltorg
.endif
.L_skip_15:
    cmp	r5, #0
    beq	.L_skip_62
    ldr	r0, =0x0000F054
    ldr	r1, =EffectContext + EffectContext_respond_to + 0x18
    movs	r2, #24
    bl	QueueDuelCommand
    b	.L_skip_63
    .ltorg
.L_skip_62:
    ldr	r0, =0x0000F051
    ldr	r1, =EffectContext + EffectContext_respond_to
    movs	r2, #24
    bl	QueueDuelCommand
.L_skip_63:
    ldr	r1, =DuelEngine
    movs	r2, #212
    lsl	r2, r2, #2
    add	r1, r1, r2
    movs	r0, #17
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r2, =EffectContext
    ldr	r0, =EffectContext_unused_7BC_0
    add	r2, r2, r0
.L_skip_50:
    ldr	r3, [r2, #0]
    lsl	r1, r3, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =~EffectContext_respond_step_MASK
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_skip_34
    .ltorg
.L_skip_20:
    ldr	r0, =DuelEngine
    movs	r1, #212
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_64
    b	.L_skip_34
.L_skip_64:
    ldr	r2, =EffectContext_unused_7BC_0
    add	r3, r6, r2
    ldr	r2, [r3, #0]
    movs	r0, #255
    lsl	r0, r0, #10
    and	r0, r2
    movs	r1, #192
    lsl	r1, r1, #6
    cmp	r0, r1
    bne	.L_skip_65
    ldr	r0, =~EffectContext_respond_step_MASK
    and	r0, r2
    movs	r1, #202
    lsl	r1, r1, #9
    orr	r0, r1
    str	r0, [r3, #0]
    ldr	r0, =EffectContext_respond_to
    add	r3, r6, r0
    b	.L_skip_41
.ifndef REGION_JP
    .ltorg
.endif
    .ltorg
.L_skip_65:
    ldr	r1, =EffectContext_respond_to
    add	r0, r6, r1
    b	.L_skip_42
    .ltorg
.L_skip_22:
    cmp	r5, #0
    beq	.L_skip_66
    ldr	r4, =EffectContext + EffectContext_respond_to + 0x18
    add	r0, r4, #0
    bl	AiNegatesEffect
    cmp	r0, #0
    beq	.L_skip_67
    add	r0, r4, #0
    sub	r0, #24
    b	.L_skip_42
    .ltorg
.L_skip_66:
    ldr	r4, =EffectContext + EffectContext_respond_to
    add	r0, r4, #0
    movs	r1, #0
    bl	RunAiTrapResponse
    cmp	r0, #0
    beq	.L_skip_67
    ldr	r0, [r4, #0]
    ldr	r1, =~CardEffectArgs_event_MASK
    and	r0, r1
    str	r0, [r4, #0]
    b	.L_skip_68
    .ltorg
.L_skip_67:
    ldr	r3, =EffectContext
    ldr	r2, =EffectContext_unused_7BC_0
    add	r4, r3, r2
    ldr	r2, [r4, #0]
    movs	r0, #255
    lsl	r0, r0, #10
    and	r0, r2
    movs	r1, #168
    lsl	r1, r1, #7
    cmp	r0, r1
    bne	.L_skip_69
    ldr	r0, =~EffectContext_respond_step_MASK
    and	r0, r2
    movs	r1, #202
    lsl	r1, r1, #9
    orr	r0, r1
    str	r0, [r4, #0]
    ldr	r0, =EffectContext_respond_to
    add	r3, r3, r0
.L_skip_41:
    ldrb	r2, [r3, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    movs	r0, #1
    and	r1, r0
    movs	r0, #2
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
    b	.L_skip_34
.ifndef REGION_JP
    .ltorg
.endif
    .ltorg
.L_skip_69:
    ldr	r1, =EffectContext_respond_to
    add	r0, r3, r1
    b	.L_skip_42
    .ltorg
.L_skip_9:
    ldr	r2, =EffectContext_respond_to
    add	r0, r6, r2
.L_skip_42:
    ldr	r1, [r0, #0]
    ldr	r2, =~CardEffectArgs_event_MASK
    and	r1, r2
    str	r1, [r0, #0]
.L_skip_68:
    movs	r0, #1
.L_skip_38:
    movs	r3, #128
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
