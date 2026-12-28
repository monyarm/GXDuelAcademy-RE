.file "effectFusionFromGraveyard.S"
.thumb
@ Effect (card_effect_table +4) of Miracle Fusion and Dragon's Mirror: Fusion Summon by
@ removing materials from play.  Called once per step with r0 = the activating card
@ ref (bit 0 player: set = CPU) and the step in EffectContext+0x7C6; returns the next
@ step (0 = fail / done):
@   128  check (ConditionFusionFromGraveyard); CPU: take the AI's pick -> 126, human: ask -> 127
@   127  Fusion Monster selection dialogue                            -> 126
@   126  record the pick (+0x808), its fusion record (+0x809) and the
@        materials on hand (BuildTargetListCondition -> +0x812, count +0x80A);
@        CPU: copy the AI's materials -> 124, human: ask -> 125
@   125  material selection dialogue                                  -> 124
@   124  remove the chosen materials (SendCardToGraveyard mode 0x102)  -> 99
@    99  Special Summon the pick (UFOroid Fighter: show its ATK text)  -> 98
@    98  count the Fusion Summon, tutorial message                    -> 97
@ Which card may be picked (Elemental Hero / Dragon) is decided in the condition.
@ DuelState+0x24.. holds the chosen card(s), one per word, card ref in bits 11-18.
EffectFusionFromGraveyard:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #256
    add	r6, r0, #0
    add	r2, r1, #0
    movs	r0, #8               @ card ref flag (byte 2 bit 3): nothing to do
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_not_flagged
    b	.L_fail
.L_not_flagged:
    ldr	r1, =EffectContext
    ldr	r3, =EffectContext_handler_step       @ current step
    add	r0, r1, r3
    ldrb	r0, [r0, #0]
    sub	r0, #98               @ steps 98..128
    add	r5, r1, #0
    cmp	r0, #30
    bls	.L_dispatch
    b	.L_fail
.L_dispatch:
    lsl	r0, r0, #2
    ldr	r1, =.L_steps
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_steps:
    .word .L_step98_bookkeeping
    .word .L_step99_summon
    .word .L_fail
    .word .L_fail
    .word .L_fail
    .word .L_fail
    .word .L_fail
    .word .L_fail
    .word .L_fail
    .word .L_fail
    .word .L_fail
    .word .L_fail
    .word .L_fail
    .word .L_fail
    .word .L_fail
    .word .L_fail
    .word .L_fail
    .word .L_fail
    .word .L_fail
    .word .L_fail
    .word .L_fail
    .word .L_fail
    .word .L_fail
    .word .L_fail
    .word .L_fail
    .word .L_fail
    .word .L_step124_remove_materials
    .word .L_step125_pick_materials
    .word .L_step126_find_materials
    .word .L_step127_pick_fusion_monster
    .word .L_step128_check
.L_step128_check:
    add	r0, r6, #0
    add	r1, r2, #0
    bl	ConditionFusionFromGraveyard
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_step128_ok
    b	.L_fail
.L_step128_ok:
    movs	r0, #1               @ CPU?
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_step128_human
    ldr	r3, =DuelState
    ldr	r0, =AiWork  @ AI: chosen Fusion Monster at +0xE5
    add	r0, #229
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #11
    ldr	r0, [r3, #36]
    ldr	r1, =~CardListEntry_location_MASK
    and	r0, r1
    orr	r0, r2
    str	r0, [r3, #36]
    movs	r0, #126
    b	.L_return
    .ltorg
.L_step128_human:
    ldr	r0, =str_select_fusion_monster_in_the_list_to_spe
    bl	AskQuestion
    movs	r0, #127
    b	.L_return
    .ltorg
.L_step127_pick_fusion_monster:
    ldrb	r7, [r6, #0]
    lsl	r0, r7, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldr	r4, =Duelist
    ldrh	r6, [r6, #0]
    lsl	r3, r6, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r1, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r3, =DUELIST_SIZE
    mul	r1, r3
    add	r2, r2, r1
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r2, [r1, #0]
    movs	r1, #18              @ FusionSummonDialogue(player, 18, activating card ordinal)
    bl	FusionSummonDialogue
    movs	r0, #126
    b	.L_return
    .ltorg
.L_step126_find_materials:
    ldr	r0, =DuelState
    mov	r8, r0
    ldr	r0, [r0, #36]
    lsr	r0, r0, #11
    ldr	r1, =EffectContext_monster_to_summon          @ EffectContext+0x808: the picked Fusion Monster
    add	r4, r5, r1
    strb	r0, [r4, #0]
    ldrb	r0, [r4, #0]
    bl	FusionRecordIndex     @ its fusion record index (-1: none)
    cmp	r0, #0
    bge	.L_step126_have_record
    b	.L_fail
.L_step126_have_record:
    ldr	r2, =EffectContext_summon_record_index          @ +0x809: fusion record index
    add	r7, r5, r2
    strb	r0, [r7, #0]
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #0]
    ldr	r3, =EffectContext_candidate_locations          @ +0x812: material candidates
    add	r2, r5, r3
    bl	BuildTargetListCondition
    ldr	r2, =EffectContext_candidate_count          @ +0x80A: candidate count
    add	r1, r5, r2
    strb	r0, [r1, #0]
    lsl	r0, r0, #24
    cmp	r0, #0
    bne	.L_step126_have_materials
    b	.L_fail
.L_step126_have_materials:
    movs	r0, #1               @ CPU?
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_step126_human
    ldr	r5, =card_type_category_lut
    ldrb	r3, [r7, #0]
    lsl	r0, r3, #4
    add	r0, r0, r5
    ldrb	r0, [r0, #2]         @ fusion record material count (bits 0-2)
    lsl	r0, r0, #29
    movs	r4, #0
    cmp	r0, #0
    beq	.L_next_step124
    ldr	r0, =AiWork  @ AI: chosen materials, u16 each at +0xE8
    mov	ip, r7
    mov	r3, r8
    add	r3, #36
    add	r2, r0, #0
    add	r2, #232
    movs	r7, #255
    mov	r8, r7
    ldr	r6, =~CardListEntry_location_MASK
.L_step126_ai_material_loop:
    mov	r1, r8
    ldrh	r0, [r2, #0]
    and	r1, r0
    lsl	r1, r1, #11
    ldr	r0, [r3, #0]
    and	r0, r6
    orr	r0, r1
    stmia	r3!, {r0}
    add	r2, #2
    add	r4, #1
    mov	r1, ip
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #4
    add	r0, r0, r5
    ldrb	r0, [r0, #2]
    lsl	r0, r0, #29
    lsr	r0, r0, #29
    cmp	r4, r0
    blt	.L_step126_ai_material_loop
    b	.L_next_step124
    .ltorg
.L_step126_human:              @ "Select %d monsters in the list to use ..."
    ldr	r1, =str_select_6_d_7_monsters_in_the_list_to_use
    ldr	r2, =card_type_category_lut
    ldrb	r7, [r7, #0]
    lsl	r0, r7, #4
    add	r0, r0, r2
    ldrb	r0, [r0, #2]
    lsl	r2, r0, #29
    lsr	r2, r2, #29
    mov	r0, sp
    bl	ReplaceNumberInTemplate
    mov	r0, sp
    bl	AskQuestion
    movs	r0, #125
    b	.L_return
    .ltorg
.L_step125_pick_materials:
    movs	r0, #6
    movs	r1, #0
    bl	StartEffectCardList
    movs	r4, #0
    ldr	r1, =EffectContext
    ldr	r2, =EffectContext_candidate_count
    add	r0, r1, r2
    ldrb	r3, [r0, #0]
    cmp	r4, r3
    bge	.L_step125_dialogue
    add	r6, r0, #0
    ldr	r7, =EffectContext_candidate_locations
    add	r5, r1, r7
.L_step125_release_loop:
    add	r0, r4, r5
    ldrb	r0, [r0, #0]
    bl	AddLocationToCardList
    add	r4, #1
    ldrb	r0, [r6, #0]
    cmp	r4, r0
    blt	.L_step125_release_loop
.L_step125_dialogue:
    ldr	r1, =card_type_category_lut
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_summon_record_index
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #4
    add	r0, r0, r1
    ldrb	r0, [r0, #2]
    lsl	r1, r0, #29
    lsr	r1, r1, #29
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    add	r2, r4, #0
    movs	r3, #6
    bl	InitCardListScreen
    add	r2, r4, #0
    sub	r2, #36
    movs	r0, #63
    ldrb	r3, [r2, #31]
    and	r0, r3
    strb	r0, [r2, #31]
    sub	r4, #4
    movs	r0, #4
    neg	r0, r0
    ldrb	r7, [r4, #0]
    and	r0, r7
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
.L_next_step124:
    movs	r0, #124
    b	.L_return
    .ltorg
.L_step124_remove_materials:
    ldr	r1, =card_type_category_lut
    ldr	r2, =EffectContext_summon_record_index
    add	r0, r5, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #4
    add	r1, r0, r1
    ldrb	r3, [r1, #2]
    lsl	r0, r3, #29
    movs	r4, #0
    cmp	r0, #0
    beq	.L_step124_copied
    add	r2, r1, #0
    ldr	r3, =DuelState
.L_step124_copy_loop:
    mov	r7, sp
    add	r0, r7, r4
    ldr	r1, [r3, #36]
    lsr	r1, r1, #11
    strb	r1, [r0, #0]
    add	r3, #4
    add	r4, #1
    ldrb	r1, [r2, #2]
    lsl	r0, r1, #29
    lsr	r0, r0, #29
    cmp	r4, r0
    blt	.L_step124_copy_loop
.L_step124_copied:
    bl	CleanupCardActions
    ldr	r2, =card_type_category_lut
    ldr	r0, =EffectContext
    ldr	r3, =EffectContext_summon_record_index
    add	r1, r0, r3
    ldrb	r7, [r1, #0]
    lsl	r0, r7, #4
    add	r0, r0, r2
    ldrb	r0, [r0, #2]
    lsl	r0, r0, #29
    movs	r4, #0
    cmp	r0, #0
    beq	.L_step124_done
    add	r7, r2, #0
    add	r5, r1, #0
.L_step124_remove_loop:         @ SendCardToGraveyard(material, 0x102 = remove from play?, activating card)
    mov	r1, sp
    add	r0, r1, r4
    ldrb	r0, [r0, #0]
    ldrh	r3, [r6, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    movs	r1, #129
    lsl	r1, r1, #1
    bl	SendCardToGraveyard
    add	r4, #1
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #4
    add	r0, r0, r7
    ldrb	r0, [r0, #2]
    lsl	r0, r0, #29
    lsr	r0, r0, #29
    cmp	r4, r0
    blt	.L_step124_remove_loop
.L_step124_done:
    bl	ProcessCardActions
    movs	r0, #99
    b	.L_return
    .ltorg
.L_step99_summon:
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r3, =EffectContext_monster_to_summon
    add	r7, r5, r3
    ldrb	r1, [r7, #0]
    movs	r2, #1
    movs	r3, #1
    bl	RecordSpecialSummonAskPosition
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    ldrb	r2, [r7, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldr	r1, =CARD_UFOROID_FIGHTER   @ its ATK is the materials' total: show it
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_step99_not_uforoid
    movs	r0, #1
    ldrb	r1, [r6, #0]
    and	r0, r1
    movs	r4, #62
    cmp	r0, #0
    beq	.L_step99_have_text_id
    ldr	r4, =ACTION_PLAYER_1 | ACTION_SET_EFFECT_VALUE_BYTES
.L_step99_have_text_id:
    ldrb	r1, [r7, #0]
    ldr	r2, =EffectContext_candidate_locations
    add	r0, r5, r2
    ldrb	r2, [r0, #0]
    ldr	r3, =EffectContext_candidate_locations + 0x1
    add	r0, r5, r3
    ldrb	r3, [r0, #0]
    add	r0, r4, #0
    bl	QueueActionParams3
.L_step99_not_uforoid:
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_next_step98
    ldr	r0, =SysState
    movs	r7, #130
    lsl	r7, r7, #2
    add	r0, r0, r7
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #22
    lsr	r4, r4, #26
    ldr	r0, =EffectContext
    ldr	r1, =EffectContext_monster_to_summon
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r4, #0
    movs	r1, #4
    movs	r3, #0
    bl	ShowEffectActivationDialogue
.L_next_step98:
    movs	r0, #98
    b	.L_return
    .ltorg
.L_step98_bookkeeping:
    ldr	r3, =Duelist   @ Fusion Summon counter? bits 5-11 of +0x16, capped at 127
    ldrh	r2, [r3, #22]
    lsl	r1, r2, #20
    lsr	r0, r1, #25
    cmp	r0, #126
    bhi	.L_step98_counter_full
    add	r0, #1
    movs	r1, #127
    and	r0, r1
    lsl	r0, r0, #5
    ldr	r1, =~Duelist_fusion_summons_MASK
    and	r1, r2
    orr	r1, r0
    strh	r1, [r3, #22]
.L_step98_counter_full:
    ldr	r2, =SysState
    movs	r7, #130
    lsl	r7, r7, #2
    add	r1, r2, r7
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #5
    bne	.L_next_step97
    ldr	r1, =SysState_duel
    add	r0, r2, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #4
    bne	.L_next_step97
    ldr	r2, =TargetSelect - Duelist + TargetSelect_duel_music_enabled       @ tutorial message already shown (bit 1)
    add	r1, r3, r2
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_next_step97
    movs	r0, #1
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    bne	.L_next_step97
    ldr	r0, =str_special_summon_a_monster_via_fusion_good
    bl	ExamDialogueShow
.L_next_step97:
    movs	r0, #97
    b	.L_return
    .ltorg
.L_fail:
    movs	r0, #0
.L_return:
    add	sp, #256
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
