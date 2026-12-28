.file "runAction.S"
.thumb
RunAction:
    push	{r4, lr}
    movs	r4, #0
    ldr	r0, =ActionQueue
    ldr	r1, =0x00000FFF
    ldrh	r2, [r0, #0]
    and	r1, r2
    sub	r2, r1, #1
    movs	r1, #128
    lsl	r1, r1, #1
    add	r3, r0, #0
    cmp	r2, r1
    bls	.L_skip
    b	.L_case_103
.L_skip:
    lsl	r0, r2, #2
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
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
    .word .L_case_12
    .word .L_case_13
    .word .L_case_14
    .word .L_case_15
    .word .L_case_16
    .word .L_case_17
    .word .L_case_18
    .word .L_case_19
    .word .L_case_20
    .word .L_case_21
    .word .L_case_22
    .word .L_case_23
    .word .L_case_24
    .word .L_case_25
    .word .L_case_26
    .word .L_case_27
    .word .L_case_28
    .word .L_case_29
    .word .L_case_30
    .word .L_case_31
    .word .L_case_32
    .word .L_case_33
    .word .L_case_34
    .word .L_case_35
    .word .L_case_36
    .word .L_case_37
    .word .L_case_38
    .word .L_case_39
    .word .L_case_40
    .word .L_case_41
    .word .L_case_42
    .word .L_case_43
    .word .L_case_44
    .word .L_case_45
    .word .L_case_46
    .word .L_case_47
    .word .L_case_48
    .word .L_case_49
    .word .L_case_50
    .word .L_case_51
    .word .L_case_52
    .word .L_case_53
    .word .L_case_54
    .word .L_case_55
    .word .L_case_56
    .word .L_case_57
    .word .L_case_58
    .word .L_case_59
    .word .L_case_60
    .word .L_case_61
    .word .L_case_62
    .word .L_case_63
    .word .L_case_64
    .word .L_case_65
    .word .L_case_66
    .word .L_case_67
    .word .L_case_68
    .word .L_case_69
    .word .L_case_70
    .word .L_case_71
    .word .L_case_72
    .word .L_case_73
    .word .L_case_74
    .word .L_case_75
    .word .L_case_76
    .word .L_case_77
    .word .L_case_78
    .word .L_case_79
    .word .L_case_80
    .word .L_case_81
    .word .L_case_82
    .word .L_case_83
    .word .L_case_84
    .word .L_case_85
    .word .L_case_86
    .word .L_case_87
    .word .L_case_88
    .word .L_case_89
    .word .L_case_90
    .word .L_case_91
    .word .L_case_92
    .word .L_case_93
    .word .L_case_94
    .word .L_case_95
    .word .L_case_96
    .word .L_case_97
    .word .L_case_98
    .word .L_case_99
    .word .L_case_100
    .word .L_case_101
    .word .L_case_102
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_103
    .word .L_case_104
    .word .L_case_105
.L_case:
    bl	ActionRefreshSelectedCard
    b	.L_skip_2
.L_case_2:
    bl	ActionShowCard
    b	.L_skip_2
.L_case_3:
    bl	ActionRefreshCardStats
    b	.L_skip_2
.L_case_4:
    bl	ActionShowMessage
    b	.L_skip_2
.L_case_5:
    bl	ActionShowFullText
    b	.L_skip_2
.L_case_8:
    bl	ActionFixCursorInfo
    b	.L_skip_2
.L_case_6:
    bl	ActionShowSelectScreen
    b	.L_skip_2
.L_case_7:
    bl	ActionPointToZone
    b	.L_skip_2
.L_case_12:
    bl	ActionBeginTurn
    movs	r4, #1
    b	.L_skip_2
.L_case_13:
    bl	ActionFinishTurn
    movs	r4, #1
    b	.L_skip_2
.L_case_14:
    bl	ActionShowTurnPass
    b	.L_skip_2
.L_case_15:
    bl	ActionEndDuel
    b	.L_skip_2
.L_case_16:
    bl	ActionShowMatchResult
    b	.L_skip_2
.L_case_17:
    bl	ActionShowExodia
    b	.L_skip_2
.L_case_18:
    bl	ActionShowDestinyBoard
    b	.L_skip_2
.L_case_19:
    bl	ActionShowFinalCountdown
    b	.L_skip_2
.L_case_20:
    bl	ActionShowTimeUp
    b	.L_skip_2
.L_case_9:
    bl	ActionTossCoin
    b	.L_skip_2
.L_case_10:
    bl	RunCoinFlipAction
    b	.L_skip_2
.L_case_11:
    bl	ActionRollDie
    b	.L_skip_2
.L_case_27:
    bl	ActionSetLifePoints
    b	.L_skip_2
.L_case_28:
    bl	ActionFadeIn
    b	.L_skip_2
.L_case_29:
    bl	ActionFadeOut
    b	.L_skip_2
.L_case_30:
    bl	ActionStartDuel
    b	.L_skip_2
.L_case_31:
    bl	ActionShowDuelNumber
    b	.L_skip_2
.L_case_32:
    bl	RefreshAllCardStats
    b	.L_skip_2
.L_case_33:
    bl	ActionPlaceToken
    b	.L_skip_2
.L_case_34:
    bl	ActionChangeField
    b	.L_skip_2
.L_case_35:
    bl	ActionBlockMonsterZone
    b	.L_skip_2
.L_case_38:
    bl	ActionShowChain
    b	.L_skip_2
.L_case_39:
    bl	ActionShowJustAMoment
    b	.L_skip_2
.L_case_40:
    bl	ActionShowSurrender
    b	.L_skip_2
.L_case_41:
    movs	r0, #1
    b	.L_skip_3
.L_case_42:
    movs	r0, #0
.L_skip_3:
    bl	ActionChangeLifePoints
    movs	r4, #1
    b	.L_skip_2
.L_case_43:
    bl	ActionPayLifePoints
    movs	r4, #1
    b	.L_skip_2
.L_case_44:
    bl	ActionSkipTurn
    b	.L_skip_2
.L_case_48:
    bl	ActionSetDropOffActive
    b	.L_skip_2
.L_case_45:
    bl	ActionSkipDraw
    b	.L_skip_2
.L_case_46:
    bl	ActionSkipStandby
    b	.L_skip_2
.L_case_47:
    bl	ActionSkipBattle
    b	.L_skip_2
.L_case_49:
    bl	ActionEndBattlePhase
    b	.L_skip_2
.L_case_50:
    bl	ActionForbidPositionChanges
    b	.L_skip_2
.L_case_51:
    bl	ActionSetSummonLimits
    b	.L_skip_2
.L_case_52:
    bl	ActionLimitNextSummons
    b	.L_skip_2
.L_case_53:
    bl	ActionListLocation
    b	.L_skip_2
.L_case_54:
    bl	ActionCardEffect
    b	.L_skip_2
.L_case_21:
    movs	r0, #0
    bl	ActionEnterPhase
    b	.L_skip_2
.L_case_22:
    movs	r0, #1
    bl	ActionEnterPhase
    b	.L_skip_2
.L_case_23:
    movs	r0, #2
    bl	ActionEnterPhase
    b	.L_skip_2
.L_case_24:
    bl	ActionEnterBattlePhase
    b	.L_skip_2
.L_case_25:
    movs	r0, #4
    bl	ActionEnterPhase
    b	.L_skip_2
.L_case_26:
    movs	r0, #5
    bl	ActionEnterPhase
    b	.L_skip_2
.L_case_37:
    bl	ActionDrawCards
    movs	r4, #1
    b	.L_skip_2
.L_case_36:
    bl	ActionShuffleDeck
    b	.L_skip_2
.L_case_55:
    bl	ActionHighlightZone
.L_case_56:
    bl	ActionShowCardMove
    movs	r4, #1
    b	.L_skip_2
.L_case_57:
    bl	ActionChangePosition
    movs	r4, #1
    b	.L_skip_2
.L_case_58:
    bl	ActionFlipCard
    movs	r4, #1
    b	.L_skip_2
.L_case_59:
    bl	ActionSetCardFlag
    movs	r4, #1
    b	.L_skip_2
.L_case_60:
    bl	ActionClearCardFlag
    movs	r4, #1
    b	.L_skip_2
.L_case_61:
    bl	ActionSetEffectValue
    movs	r4, #1
    b	.L_skip_2
.L_case_62:
    bl	ActionSetEffectValueBytes
    movs	r4, #1
    b	.L_skip_2
.L_case_63:
    bl	ActionSetTurnCounter
    movs	r4, #1
    b	.L_skip_2
.L_case_64:
    bl	ActionIncrementTurnCounter
    movs	r4, #1
    b	.L_skip_2
.L_case_65:
    bl	ActionDecrementTurnCounter
    movs	r4, #1
    b	.L_skip_2
.L_case_66:
    bl	ActionResetTurnCounter
    movs	r4, #1
    b	.L_skip_2
.L_case_67:
    bl	ActionSetSpellCounters
    movs	r4, #1
    b	.L_skip_2
.L_case_68:
    bl	ActionAddSpellCounter
    movs	r4, #1
    b	.L_skip_2
.L_case_69:
    bl	ActionRemoveSpellCounters
    movs	r4, #1
    b	.L_skip_2
.L_case_70:
    bl	ActionClearSpellCounters
    movs	r4, #1
    b	.L_skip_2
.L_case_71:
    bl	ActionSetSummonFlags
    b	.L_skip_2
.L_case_72:
    bl	ActionLinkEquip
    movs	r4, #1
    b	.L_skip_2
.L_case_73:
    bl	ActionLinkEquipCard
    movs	r4, #1
    b	.L_skip_2
.L_case_74:
    bl	ActionLinkCard
    movs	r4, #1
    b	.L_skip_2
.L_case_75:
    bl	ActionLinkCardOrZone
    movs	r4, #1
    b	.L_skip_2
.L_case_76:
    bl	ActionUnlinkCard
    movs	r4, #1
    b	.L_skip_2
.L_case_77:
    bl	ActionUnlinkCardWithTemporaryLinks
    movs	r4, #1
    b	.L_skip_2
.L_case_78:
    bl	ActionClearLinkedBy
    movs	r4, #1
    b	.L_skip_2
.L_case_79:
    bl	ActionSetCardNegated
    movs	r4, #1
    b	.L_skip_2
.L_case_80:
    bl	NegateChainLink
    b	.L_skip_2
.L_case_81:
    bl	ActionSetLifetime
    b	.L_skip_2
.L_case_82:
    bl	ActionSetAttackLockTurns
    b	.L_skip_2
.L_case_83:
    bl	ActionEndLinksOfKind
    b	.L_skip_2
.L_case_84:
    bl	ActionShowHandCard
    b	.L_skip_2
.L_case_85:
    bl	ActionShowSummonedMonster
    b	.L_skip_2
.L_case_86:
    bl	ActionShowSummonFromHand
    b	.L_skip_2
.L_case_87:
    bl	ActionHighlightCard
    b	.L_skip_2
.L_case_88:
    bl	ActionShowCardToGraveyard
    b	.L_skip_2
.L_case_89:
    bl	ActionShowCardCutIn
    b	.L_skip_2
.L_case_90:
    bl	ActionShowDeckTopCard
    b	.L_skip_2
.L_case_91:
    bl	ActionSetCardEffectFlags
    b	.L_skip_2
.L_case_92:
    bl	ActionOpenBattleDisplay
    b	.L_skip_2
.L_case_93:
    bl	ActionRunBattleDisplay
    b	.L_skip_2
.L_case_94:
    bl	InitializeBattleAttackFlags
    b	.L_skip_2
.L_case_95:
    bl	ClearAllMonsterCanAttackFlags
    b	.L_skip_2
.L_case_96:
    bl	ActionAttackMonster
    b	.L_skip_2
.L_case_97:
    bl	ActionAttackDirectly
    b	.L_skip_2
.L_case_98:
    bl	MarkMonsterCannotAttack
    b	.L_skip_2
.L_case_99:
    bl	MarkMonsterCanAttack
    b	.L_skip_2
.L_case_100:
    bl	ActionEndBattle
    b	.L_skip_2
.L_case_101:
    bl	ActionZeroAttackerAtk
    b	.L_skip_2
.L_case_102:
    bl	ActionNegateAttack
    b	.L_skip_2
.L_case_104:
    bl	ActionShowCutIn
    b	.L_skip_2
.L_case_105:
    bl	ActionDuelistSpeaks
    b	.L_skip_2
.L_case_103:
    movs	r4, #0
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r3, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip_2:
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r1, r1, r2
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
.L_skip_4:
    cmp	r4, #0
    beq	.L_return
    ldr	r0, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_stats_refresh_pending
    add	r0, r0, r1
    movs	r1, #1
    ldrb	r2, [r0, #0]
    orr	r1, r2
    movs	r2, #2
    orr	r1, r2
    strb	r1, [r0, #0]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
