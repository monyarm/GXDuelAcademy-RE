.file "calculateDP.S"
.thumb
#define DP_REWARD r7
#define DP_WORK r5
#define STAT_BASE r4
#define STAT_INDEX r6
#define EVENT_BASE r8
CalculateDP:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #256
    movs	DP_REWARD, #0
    movs	DP_WORK, #0
    movs	r0, #0
    bl	InitResultTextCanvas
.ifdef REGION_JP
    ldr	r0, =SysState
    mov	r8, r0
    ldr	r0, =0x0000020A
.else
    ldr	r0, .L_pool_1
    mov	r8, r0
    ldr	r0, .L_pool_2
.endif
    add	r0, r8
    ldrh	r0, [r0, #0]
    cmp	r0, #DUEL_FONTAINE_DROPOUT
.ifdef REGION_JP
    bne	.L_jp
    ldr	r0, =Duelist
    ldr	r7, [r0, #0]
    ldr	r5, =0x00002007
    ldr	r4, =str_remaining_lp
.else
    bne	.L_MainBranch
    ldr	r0, .L_pool_3
    ldr	DP_REWARD, [r0, #0]
    ldr	DP_WORK, [pc, #136]
    ldr	r4, .L_pool_4
.endif
    movs	r0, #10
    movs	r1, #2
    add	r2, r5, #0
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    movs	r1, #2
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #206
    movs	r1, #14
    add	r2, r5, #0
    add	r3, r7, #0
    bl	DrawSjisNumber
    movs	r0, #206
    movs	r1, #14
    movs	r2, #1
    add	r3, r7, #0
    bl	DrawSjisNumber
    bl	CopyResultCanvasToBg
    bl	InitResultLinesCanvas
.ifdef REGION_JP
    ldr	r2, =0x00002001
    ldr	r1, =0xFFFFFE44
.else
    ldr	r2, .L_pool_5
    ldr	r1, .L_pool_6
.endif
    add	r4, r4, r1
    movs	r0, #2
    movs	r1, #8
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #2
    movs	r1, #8
    movs	r2, #7
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #192
    movs	r1, #20
    add	r2, r5, #0
    add	r3, r7, #0
    bl	DrawSjisNumber
    movs	r0, #192
    movs	r1, #20
    movs	r2, #1
    add	r3, r7, #0
    bl	DrawSjisNumber
    bl	CopyResultTextToBg
    add	r0, r7, #0
    bl	IncrementDP
    movs	r0, #28
    b	.L_MainExit
    @ literal pool/table at 0x08AFE2
.ifdef REGION_JP
    .ltorg
.L_jp:
    ldr	r2, =0x00002007
    ldr	r4, =str_victory_conditions_2
.else
    .hword 0x0000
.L_pool_1:
    .word SysState
.L_pool_2:
    .word 0x0000020A
.L_pool_3:
    .word Duelist
    .word 0x00002007
.L_pool_4:
    .word str_remaining_lp
.L_pool_5:
    .word 0x00002001
.L_pool_6:
    .word 0xFFFFFDE8
.L_MainBranch:
    ldr	r2, .L_pool_7
    ldr	r4, .L_pool_8
.endif
    movs	r0, #10
    movs	r1, #2
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    movs	r1, #2
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    movs	r6, #14
.ifdef REGION_JP
    ldr	r0, =0x00000209
.else
    ldr	r0, .L_pool_9
.endif
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #29
    sub	r0, #1
    cmp	r0, #4
    bhi	.L_RewardContinue
    lsl	r0, r0, #2
.ifdef REGION_JP
    ldr	r1, =.L_jp_2
.else
    ldr	r1, .L_pool_10
.endif
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    @ literal pool/table at 0x08B036
.ifdef REGION_JP
    .ltorg
.L_jp_2:
    .word .L_jp_3
    .word .L_jp_4
    .word .L_jp_5
    .word .L_jp_6
    .word .L_jp_7
.L_jp_3:
    ldr	r3, =str_your_opponent_has_0_lp
.else
    .hword 0x0000
.L_pool_7:
    .word 0x00002007
.L_pool_8:
    .word str_victory_conditions_2
.L_pool_9:
    .word 0x00000209
.L_pool_10:
    .word .L_case_10c
.L_CaseDefault:
.L_case_10c:
    .word .L_case_120
    .word .L_case_134
    .word .L_case_14c
    .word .L_case_164
    .word .L_case_17c
.L_Case30:
.L_case_120:
    ldr	r3, .L_pool_11
.endif
    movs	r0, #30
    add	r1, r6, #0
    movs	r2, #7
    bl	DrawText
    add	r7, #100
    b	.L_RewardContinue
    @ literal pool/table at 0x08B06C
.ifdef REGION_JP
    .ltorg
.L_jp_4:
    ldr	r3, =str_your_opponents_deck_is_empty
.else
.L_pool_11:
    .word str_your_opponent_has_0_lp
.L_Case30Alt:
.L_case_134:
    ldr	r3, .L_pool_12
.endif
    movs	r0, #30
    add	r1, r6, #0
    movs	r2, #7
    bl	DrawText
    movs	r2, #250
    lsl	r2, r2, #1
    b	.L_RewardScale
    @ literal pool/table at 0x08B082
.ifdef REGION_JP
    .ltorg
.L_jp_5:
    ldr	r0, =0x00000FBB
.else
    .hword 0x0000
.L_pool_12:
    .word str_your_opponents_deck_is_empty
.L_CaseRandom:
.L_case_14c:
    ldr	r0, .L_pool_13
.endif
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    movs	r0, #250
    lsl	r0, r0, #1
    add	r7, r7, r0
    b	.L_RewardContinue
    @ literal pool/table at 0x08B09A
.ifdef REGION_JP
    .ltorg
.L_jp_6:
    ldr	r0, =0x00001468
.else
    .hword 0x0000
.L_pool_13:
    .word 0x00000FBB
.L_CaseBonus:
.L_case_164:
    ldr	r0, .L_pool_14
.endif
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r5, r0, #16
.ifdef REGION_JP
    ldr	r1, =0x00000BB8
.else
    ldr	r1, .L_pool_15
.endif
    add	r7, r7, r1
    b	.L_RewardContinue
    @ literal pool/table at 0x08B0B0
.ifdef REGION_JP
    .ltorg
.L_jp_7:
    ldr	r0, =0x0000169C
.else
.L_pool_14:
    .word 0x00001468
.L_pool_15:
    .word 0x00000BB8
.L_CaseScaled:
.L_case_17c:
    ldr	r0, .L_pool_16
.endif
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    movs	r2, #250
    lsl	r2, r2, #2
.L_RewardScale:
    add	r7, r7, r2
.L_RewardContinue:
    cmp	r5, #0
    beq	.L_StatUpdate
.ifdef REGION_JP
    ldr	r0, =rom_game_code + 0x2
.else
    ldr	r0, .L_pool_17
.endif
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
.ifdef REGION_JP
    bne	.L_jp_8
    ldr	r1, =SaveData
.else
    bne	.L_EventText
    ldr	r1, .L_pool_18
.endif
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
.ifdef REGION_JP
    beq	.L_jp_8
    ldr	r1, =card_name_offsets_jp
.else
    beq	.L_EventText
    ldr	r1, .L_pool_19
.endif
    lsl	r0, r5, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
.ifdef REGION_JP
    ldr	r0, =card_names_jp
    b	.L_EventTextApply
    .ltorg
.L_jp_8:
    ldr	r1, =card_name_offsets
.else
    ldr	r0, .L_pool_20
    b	.L_EventTextApply
    @ literal pool/table at 0x08B0EE
    .hword 0x0000
.L_pool_16:
    .word 0x0000169C
.L_pool_17:
    .word rom_game_code + 0x2
.L_pool_18:
    .word SaveData
.L_pool_19:
    .word card_name_offsets_jp
.L_pool_20:
    .word card_names_jp
.L_EventText:
    ldr	r1, .L_pool_21
.endif
    lsl	r0, r5, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
.ifdef REGION_JP
    ldr	r0, =card_names
.else
    ldr	r0, .L_pool_22
.endif
.L_EventTextApply:
    add	r3, r1, r0
    movs	r0, #30
    add	r1, r6, #0
    movs	r2, #7
    bl	DrawText
.L_StatUpdate:
.ifdef REGION_JP
    ldr	r0, =0x00002007
.else
    ldr	r0, .L_pool_23
.endif
    mov	r9, r0
    movs	r0, #206
    add	r1, r6, #0
    mov	r2, r9
    add	r3, r7, #0
    bl	DrawSjisNumber
    movs	r0, #206
    add	r1, r6, #0
    movs	r2, #1
    add	r3, r7, #0
    bl	DrawSjisNumber
    add	r6, #14
.ifdef REGION_JP
    ldr	r1, =Duelist
    mov	sl, r1
    ldr	r2, =0x00002B10
.else
    ldr	r1, .L_pool_24
    mov	sl, r1
    ldr	r2, .L_pool_25
.endif
    add	r2, sl
    mov	r8, r2
    ldr	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_StatLoopNext
    movs	r1, #100
    bl	__udivsi3
    add	r4, r0, #0
    add	r7, r7, r4
.ifdef REGION_JP
    ldr	r5, =str_total_damage_dealt_to_opponent
.else
    ldr	r5, .L_pool_26
.endif
    movs	r0, #10
    add	r1, r6, #0
    mov	r2, r9
    add	r3, r5, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r6, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	DrawText
    add	r6, #12
    movs	r0, #206
    add	r1, r6, #0
    mov	r2, r9
    add	r3, r4, #0
    bl	DrawSjisNumber
    movs	r0, #206
    add	r1, r6, #0
    movs	r2, #1
    add	r3, r4, #0
    bl	DrawSjisNumber
    add	r0, r4, #0
    movs	r1, #10
    bl	GetTextLinesHeight
    movs	r1, #198
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r4, r1, r0
.ifdef REGION_JP
    ldr	r3, =str_item_16
.else
    ldr	r3, .L_pool_27
.endif
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #7
    bl	DrawText
    sub	r4, #24
    mov	r0, r8
    ldr	r3, [r0, #0]
    add	r0, r4, #0
    add	r1, r6, #0
    mov	r2, r9
    bl	DrawSjisNumber
    mov	r1, r8
    ldr	r3, [r1, #0]
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #2
    bl	DrawSjisNumber
    add	r6, #14
.L_StatLoopNext:
.ifdef REGION_JP
    ldr	r2, =0x00002B14
.else
    ldr	r2, .L_pool_28
.endif
    add	r2, sl
    mov	r8, r2
    ldr	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_EventNext
    movs	r1, #100
    bl	__udivsi3
    add	r4, r0, #0
    add	r7, r7, r4
.ifdef REGION_JP
    ldr	r5, =str_total_damage_dealt_in_battle
.else
    ldr	r5, .L_pool_29
.endif
    movs	r0, #10
    add	r1, r6, #0
    mov	r2, r9
    add	r3, r5, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r6, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	DrawText
    add	r6, #12
    movs	r0, #206
    add	r1, r6, #0
    mov	r2, r9
    add	r3, r4, #0
    bl	DrawSjisNumber
    movs	r0, #206
    add	r1, r6, #0
    movs	r2, #1
    add	r3, r4, #0
    bl	DrawSjisNumber
    add	r0, r4, #0
    movs	r1, #10
    bl	GetTextLinesHeight
    movs	r1, #198
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r4, r1, r0
.ifdef REGION_JP
    ldr	r3, =str_item_16
.else
    ldr	r3, .L_pool_27
.endif
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #7
    bl	DrawText
    sub	r4, #24
    mov	r0, r8
    ldr	r3, [r0, #0]
    add	r0, r4, #0
    add	r1, r6, #0
    mov	r2, r9
    bl	DrawSjisNumber
    mov	r1, r8
    ldr	r3, [r1, #0]
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #2
    bl	DrawSjisNumber
    add	r6, #14
.L_EventNext:
.ifdef REGION_JP
    ldr	r2, =0x00002B1A
.else
    ldr	r2, .L_pool_30
.endif
    add	r2, sl
    mov	r8, r2
    ldrh	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_EventDone
    movs	r0, #50
    ldrh	r1, [r2, #0]
    add	r5, r1, #0
    mul	r5, r0
.ifdef REGION_JP
    ldr	r4, =str_of_monsters_destroyed_in_battle
.else
    ldr	r4, .L_pool_31
.endif
    movs	r0, #10
    add	r1, r6, #0
    mov	r2, r9
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r6, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    add	r6, #12
    movs	r0, #206
    add	r1, r6, #0
    mov	r2, r9
    add	r3, r5, #0
    bl	DrawSjisNumber
    movs	r0, #206
    add	r1, r6, #0
    movs	r2, #1
    add	r3, r5, #0
    bl	DrawSjisNumber
    add	r0, r5, #0
    movs	r1, #10
    bl	GetTextLinesHeight
    movs	r1, #198
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    sub	r4, r1, r0
.ifdef REGION_JP
    ldr	r3, =str_item_16
.else
    ldr	r3, .L_pool_27
.endif
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #7
    bl	DrawText
    sub	r4, #24
    mov	r2, r8
    ldrh	r3, [r2, #0]
    add	r0, r4, #0
    add	r1, r6, #0
    mov	r2, r9
    bl	DrawSjisNumber
    mov	r0, r8
    ldrh	r3, [r0, #0]
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #2
    bl	DrawSjisNumber
    add	r6, #14
    add	r7, r7, r5
.L_EventDone:
.ifdef REGION_JP
    ldr	r4, =0x0000562C
.else
    ldr	r4, .L_pool_32
.endif
    add	r4, sl
    ldrh	r0, [r4, #0]
    sub	r0, #6
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #34
    bhi	.L_StatIncrease
    b	.L_MainContinue
.L_StatIncrease:
.ifdef REGION_JP
    ldr	r5, =str_of_turns
.else
    ldr	r5, .L_pool_33
.endif
    movs	r0, #10
    add	r1, r6, #0
    mov	r2, r9
    add	r3, r5, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r6, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	DrawText
    ldrh	r3, [r4, #0]
    add	r3, #1
.ifdef REGION_JP
    ldr	r0, =0x000003E7
.else
    ldr	r0, .L_pool_34
.endif
    cmp	r3, r0
    ble	.L_ClampStat
    add	r3, r0, #0
.L_ClampStat:
    movs	r0, #100
    add	r1, r6, #0
    mov	r2, r9
    bl	DrawSjisNumber
    ldrh	r3, [r4, #0]
    add	r3, #1
    movs	r0, #100
    add	r1, r6, #0
    movs	r2, #1
    bl	DrawSjisNumber
    add	r6, #12
    ldrh	r0, [r4, #0]
    cmp	r0, #9
    bhi	.L_Case40
    lsl	r0, r0, #2
.ifdef REGION_JP
    ldr	r1, =.L_jp_9
.else
    ldr	r1, .L_pool_35
.endif
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    @ literal pool/table at 0x08B330
.ifdef REGION_JP
    .ltorg
.L_jp_9:
    .word .L_Case0
    .word .L_Case0
    .word .L_Case1
    .word .L_Case1
    .word .L_Case2
    .word .L_Case2
    .word .L_Case2
    .word .L_Case2
    .word .L_Case2
    .word .L_Case2
.else
.L_pool_21:
    .word card_name_offsets - 0x4
.L_pool_22:
    .word card_names
.L_pool_23:
    .word 0x00002007
.L_pool_24:
    .word Duelist
.L_pool_25:
    .word 0x00002B10
.L_pool_26:
    .word str_total_damage_dealt_to_opponent
.L_pool_27:
    .word str_item_16
.L_pool_28:
    .word 0x00002B14
.L_pool_29:
    .word str_total_damage_dealt_in_battle
.L_pool_30:
    .word 0x00002B1A
.L_pool_31:
    .word str_of_monsters_destroyed_in_battle
.L_pool_32:
    .word 0x0000562C
.L_pool_33:
    .word str_of_turns
.L_pool_34:
    .word 0x000003E7
.L_pool_35:
    .word .L_case_430
.L_case_430:
    @ literal pool/table at 0x08B36C
.L_StatCases:
    .word .L_case_458
    .word .L_case_458
    .word .L_case_474
    .word .L_case_474
    .word .L_case_48c
    .word .L_case_48c
    .word .L_case_48c
    .word .L_case_48c
    .word .L_case_48c
    .word .L_case_48c
.endif
.L_Case0:
.L_case_458:
    lsl	r0, r7, #2
    add	r0, r0, r7
    lsl	r7, r0, #1
.ifdef REGION_JP
    ldr	r1, =str_victory_conditions_2 + 0xa
.else
    ldr	r1, .L_pool_36
.endif
    mov	r0, sp
    bl	StrCopy
.ifdef REGION_JP
    ldr	r1, =str_item_16 + 0x4
    b	.L_EventTextDone
    .ltorg
.else
    ldr	r1, .L_pool_37
    b	.L_EventTextDone
    @ literal pool/table at 0x08B3A6
    .hword 0x0000
.L_pool_36:
    .word str_mid_duel_progress - 0xA
.L_pool_37:
    .word 0x097D6F40
.endif
.L_Case1:
.L_case_474:
    lsl	r0, r7, #2
    add	r7, r0, r7
.ifdef REGION_JP
    ldr	r1, =str_victory_conditions_2 + 0xa
.else
    ldr	r1, .L_pool_38
.endif
    mov	r0, sp
    bl	StrCopy
.ifdef REGION_JP
    ldr	r1, =str_item_16 + 0xc
    b	.L_EventTextDone
    .ltorg
.else
    ldr	r1, .L_pool_39
    b	.L_EventTextDone
    @ literal pool/table at 0x08B3C0
.L_pool_38:
    .word str_mid_duel_progress - 0xA
.L_pool_39:
    .word 0x097D6F48
.endif
.L_Case2:
.L_case_48c:
    lsl	r7, r7, #1
.ifdef REGION_JP
    ldr	r1, =str_victory_conditions_2 + 0xa
.else
    ldr	r1, .L_pool_40
.endif
    mov	r0, sp
    bl	StrCopy
.ifdef REGION_JP
    ldr	r1, =str_item_16 + 0x14
.else
    ldr	r1, .L_pool_41
.endif
.L_EventTextDone:
    mov	r0, sp
    bl	StrCat
    mov	r0, sp
    bl	GetTextWidth
    movs	r4, #216
    sub	r0, r4, r0
.ifdef REGION_JP
    ldr	r2, =0x00002007
.else
    ldr	r2, .L_pool_42
.endif
    add	r1, r6, #0
    mov	r3, sp
    bl	DrawText
    mov	r0, sp
    bl	GetTextWidth
    sub	r4, r4, r0
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #1
    mov	r3, sp
    bl	DrawText
    b	.L_StatAdvance
    @ literal pool/table at 0x08B404
.ifdef REGION_JP
    .ltorg
.else
.L_pool_40:
    .word str_mid_duel_progress - 0xA
.L_pool_41:
    .word table_17D6F60 - 0x10
.L_pool_42:
    .word 0x00002007
.endif
.L_Case40:
    cmp	r0, #40
    bls	.L_StatAdvance
    lsr	r7, r7, #1
    add	r1, r5, #0
.ifdef REGION_JP
    add	r1, #90
.else
    add	r1, #130
.endif
    mov	r0, sp
    bl	StrCopy
    ldr	r1, .L_pool_43
    mov	r0, sp
    bl	StrCat
    mov	r0, sp
    bl	GetTextWidth
    movs	r4, #216
    sub	r0, r4, r0
    add	r1, r6, #0
    mov	r2, r9
    mov	r3, sp
    bl	DrawText
    mov	r0, sp
    bl	GetTextWidth
    sub	r4, r4, r0
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #2
    mov	r3, sp
    bl	DrawText
.L_StatAdvance:
    add	r6, #14
.L_MainContinue:
    bl	CopyResultCanvasToBg
    bl	InitResultLinesCanvas
    ldr	r2, .L_pool_44
    ldr	r4, .L_pool_45
    movs	r0, #2
    movs	r1, #8
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #2
    movs	r1, #8
    movs	r2, #7
    add	r3, r4, #0
    bl	DrawText
    ldr	r2, .L_pool_46
    movs	r0, #192
    movs	r1, #20
    add	r3, r7, #0
    bl	DrawSjisNumber
    movs	r0, #192
    movs	r1, #20
    movs	r2, #1
    add	r3, r7, #0
    bl	DrawSjisNumber
    bl	CopyResultTextToBg
    add	r0, r7, #0
    bl	IncrementDP
    add	r0, r6, #0
.L_MainExit:
    add	sp, #256
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
.L_pool_43:
    .word table_17D6F60 - 0x8
.L_pool_44:
    .word 0x00002001
.L_pool_45:
    .word str_mid_duel_progress - 0xA
.L_pool_46:
    .word 0x00002007
