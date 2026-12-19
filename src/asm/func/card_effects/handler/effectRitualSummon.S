.file "effectRitualSummon.S"
.thumb
EffectRitualSummon:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r4, =0xFFFFFE00
    add	sp, r4
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_case_3
.L_skip:
    ldr	r1, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    sub	r0, #98
    add	r5, r1, #0
    cmp	r0, #30
    bls	.L_skip_2
    b	.L_case_3
.L_skip_2:
    lsl	r0, r0, #2
    ldr	r1, =.L_card_specific_effect_table
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_card_specific_effect_table:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_4
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
.L_case_9:
    ldr	r0, =0x000007C7
    add	r1, r5, r0
    movs	r0, #0
    strb	r0, [r1, #0]
    add	r0, r6, #0
    movs	r1, #0
    bl	ConditionRitual
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_case_3
.L_skip_3:
    movs	r0, #6
    movs	r1, #0
    bl	ClearZoneEffects
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r6, [r6, #0]
    lsl	r1, r6, #23
    lsr	r1, r1, #24
    mov	r2, sp
    bl	F_0805A5EC
    ldr	r2, =0x0000080A
    add	r1, r5, r2
    strb	r0, [r1, #0]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #1
    bne	.L_skip_4
    ldr	r3, =DuelState
    mov	r0, sp
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #11
    ldr	r0, [r3, #36]
    ldr	r1, =0xFFF807FF
    and	r0, r1
    orr	r0, r2
    str	r0, [r3, #36]
    movs	r0, #126
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r5, #0
    ldrb	r0, [r1, #0]
    cmp	r5, r0
    bge	.L_skip_6
    add	r4, r1, #0
.L_loop:
    mov	r1, sp
    add	r0, r1, r5
    ldrb	r0, [r0, #0]
    bl	RemoveCardFromEffectRegister
    add	r5, #1
    ldrb	r2, [r4, #0]
    cmp	r5, r2
    blt	.L_loop
.L_skip_6:
    ldr	r0, =str_select_monster_in_the_list_to_special_su_3
    bl	AskQuestion
    movs	r0, #127
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_8:
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    movs	r1, #1
    add	r2, r4, #0
    movs	r3, #1
    bl	InitEffectDialogue
    add	r2, r4, #0
    sub	r2, #36
    movs	r0, #63
    ldrb	r1, [r2, #31]
    and	r0, r1
    strb	r0, [r2, #31]
    sub	r4, #4
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #126
    b	.L_skip_5
    .ltorg
.L_case_7:
    ldr	r0, =DuelState
    ldr	r2, [r0, #36]
    lsl	r2, r2, #13
    lsr	r2, r2, #24
    ldr	r1, =0x00000808
    add	r0, r5, r1
    strb	r2, [r0, #0]
    ldr	r3, =PlayerDuelData
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #17
    bl	F_08059E90
    ldr	r2, =0x00000809
    add	r1, r5, r2
    strb	r0, [r1, #0]
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_7
    movs	r0, #120
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =str_offer_monsters_to_meet_level_stars_requi
    bl	AskQuestion
    movs	r0, #125
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    movs	r0, #6
    movs	r1, #0
    bl	ClearZoneEffects
    movs	r7, #0
    movs	r5, #0
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    add	r1, r0, #0
    mul	r1, r4
    add	r1, ip
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r5, r0
    bge	.L_skip_8
    ldr	r1, =UnkRam_02020508
    mov	r8, r1
.L_loop_2:
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mul	r0, r4
    add	r0, r5, r0
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, ip
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    mov	r2, r8
    ldrb	r2, [r2, #0]
    cmp	r4, r2
    beq	.L_skip_9
    add	r0, r4, #0
    bl	F_08059F90
    cmp	r0, #0
    ble	.L_skip_9
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
    add	r7, #1
.L_skip_9:
    add	r5, #1
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    add	r1, r0, #0
    mul	r1, r4
    add	r1, ip
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r5, r0
    blt	.L_loop_2
.L_skip_8:
    movs	r5, #0
    ldr	r1, =TargetSelect
    mov	r8, r1
.L_loop_3:
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r5, r0
    add	r0, r8
    ldrb	r4, [r0, #0]
    add	r0, r4, #0
    bl	F_08059F90
    cmp	r0, #0
    ble	.L_skip_10
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
    add	r7, #1
.L_skip_10:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_3
    ldr	r1, =ritual_table
    ldr	r5, =EffectContext
    ldr	r2, =0x00000809
    add	r0, r5, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldrb	r0, [r0, #3]
    lsr	r1, r0, #2
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    add	r2, r4, #0
    movs	r3, #5
    bl	InitEffectDialogue
    ldr	r0, =0x0000080A
    add	r5, r5, r0
    strb	r7, [r5, #0]
    add	r2, r4, #0
    sub	r2, #36
    movs	r0, #63
    ldrb	r1, [r2, #31]
    and	r0, r1
    strb	r0, [r2, #31]
    sub	r4, #4
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #124
    b	.L_skip_5
    .ltorg
.L_case_5:
    bl	CleanupCardActions
    movs	r5, #0
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #22
    cmp	r5, r0
    blt	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    ldr	r4, =DuelState
.L_loop_4:
    ldr	r0, [r4, #36]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    ldrh	r1, [r6, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #1
    bl	SendCardToGraveyard
    add	r4, #4
    add	r5, #1
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #22
    cmp	r5, r0
    blt	.L_loop_4
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    ldr	r2, =0x00000808
    add	r1, r5, r2
    ldrb	r1, [r1, #0]
    movs	r2, #1
    movs	r3, #5
    bl	RecordMonsterSet
    movs	r0, #98
    b	.L_skip_5
    .ltorg
.L_case:
    ldr	r4, =PlayerDuelData
    ldrb	r3, [r4, #23]
    lsr	r1, r3, #4
    movs	r5, #7
    add	r0, r5, #0
    ldrb	r2, [r4, #24]
    and	r0, r2
    lsl	r0, r0, #4
    orr	r0, r1
    cmp	r0, #126
    bhi	.L_skip_13
    add	r2, r0, #1
    movs	r0, #15
    add	r1, r2, #0
    and	r1, r0
    lsl	r1, r1, #4
    and	r0, r3
    orr	r0, r1
    strb	r0, [r4, #23]
    lsr	r2, r2, #4
    and	r2, r5
    movs	r0, #8
    neg	r0, r0
    ldrb	r1, [r4, #24]
    and	r0, r1
    orr	r0, r2
    strb	r0, [r4, #24]
.L_skip_13:
    ldr	r2, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r2, r0
    add	r0, r5, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip_14
    ldr	r1, =SysState_unk_20A
    add	r0, r2, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #5
    bne	.L_skip_14
    ldr	r2, =UnkRam_0202787E - PlayerDuelData
    add	r1, r4, r2
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_14
    movs	r0, #1
    ldrb	r1, [r6, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_15
    ldr	r0, =str_special_summon_a_monster_via_ritual_good
    bl	ExamDialogueShow
.L_skip_14:
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_case_3
.L_skip_15:
    ldr	r0, =SysState
    movs	r2, #130
    lsl	r2, r2, #2
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    ldr	r0, =UnkRam_0201A550
    add	r0, #229
    ldrb	r0, [r0, #0]
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #3
    movs	r3, #0
    bl	ShowEffectActivationDialogue
    b	.L_case_3
    .ltorg
.L_case_4:
    ldr	r4, =UnkRam_0201A550
    add	r1, r4, #0
    add	r1, #230
    ldrh	r2, [r6, #0]
    lsl	r0, r2, #23
    lsr	r0, r0, #24
    ldrb	r1, [r1, #0]
    cmp	r1, r0
    bne	.L_case_3
    add	r1, r4, #0
    add	r1, #229
    ldr	r2, =0x00000808
    add	r0, r5, r2
    ldrb	r1, [r1, #0]
    ldrb	r0, [r0, #0]
    cmp	r1, r0
    bne	.L_case_3
    bl	CleanupCardActions
    movs	r5, #0
    add	r1, r4, #0
    add	r1, #231
    ldrb	r2, [r1, #0]
    lsl	r0, r2, #25
    lsr	r0, r0, #28
    cmp	r5, r0
    bge	.L_skip_12
    mov	r8, r4
    ldr	r0, =PlayerDuelData
    mov	sl, r0
    movs	r7, #127
    mov	r9, r1
.L_loop_5:
    movs	r4, #1
    lsl	r0, r5, #1
    mov	r1, r8
    add	r1, #232
    add	r0, r0, r1
    ldrh	r3, [r0, #0]
    add	r0, r3, #0
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, sl
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_16
    movs	r4, #129
.L_skip_16:
    movs	r1, #128
    lsl	r1, r1, #8
    add	r0, r1, #0
    orr	r4, r0
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    add	r1, r4, #0
    bl	SendCardToGraveyard
    add	r5, #1
    mov	r1, r9
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #25
    lsr	r0, r0, #28
    cmp	r5, r0
    blt	.L_loop_5
.L_skip_12:
    bl	ProcessCardActions
    movs	r0, #99
    b	.L_skip_5
    .ltorg
.L_case_3:
    movs	r0, #0
.L_skip_5:
    movs	r3, #128
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
