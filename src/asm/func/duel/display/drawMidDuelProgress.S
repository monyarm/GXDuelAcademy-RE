.file "drawMidDuelProgress.S"
.thumb
DrawMidDuelProgress:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #256
    movs	r7, #2
    movs	r0, #1
    bl	InitResultTextCanvas
    ldr	r2, =Duelist
    ldr	r0, =Duelist_blocked_monster_zones
    add	r1, r2, r0
    movs	r0, #224
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =Duelist_unused_2AA8_0
    add	r1, r2, r0
    movs	r0, #254
    lsl	r0, r0, #6
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =Duelist_unused_2AEB_0
    add	r1, r2, r0
    movs	r0, #66
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =Duelist_hino_kagu_tsuchi_active
    add	r1, r2, r0
    movs	r0, #64
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =Duelist_countdown_active
    add	r1, r2, r0
    movs	r0, #254
    lsl	r0, r0, #5
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r2, =TEXT_OUTLINE | TEXT_WHITE
    ldr	r4, =str_effects_that_can_be_used_during_turn
    movs	r0, #10
    add	r1, r7, #0
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    add	r7, #14
    ldr	r5, =Duelist
    ldr	r2, =Duelist_blocked_monster_zones
    add	r1, r5, r2
    movs	r0, #224
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, =CARD_ORD_4667
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r3, r0, #0
    movs	r0, #24
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    add	r7, #14
.L_skip_3:
    movs	r4, #0
    ldr	r0, =Duelist_unused_2AA8_0
    add	r1, r5, r0
    ldrh	r2, [r1, #0]
    lsl	r0, r2, #18
    lsr	r0, r0, #25
    cmp	r4, r0
    bge	.L_skip_4
    add	r6, r1, #0
.L_loop:
    ldr	r1, =Duelist_listed_locations
    add	r0, r5, r1
    add	r0, r4, r0
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	GetCardNameFromOrdId
    add	r3, r0, #0
    movs	r0, #34
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    add	r7, #14
    add	r4, #1
    ldrh	r2, [r6, #0]
    lsl	r0, r2, #18
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop
.L_skip_4:
    ldr	r6, =Duelist
    ldr	r0, =Duelist_unused_2AEB_0
    add	r4, r6, r0
    movs	r0, #2
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =CARD_WABOKU
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r3, r0, #0
    movs	r0, #24
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    add	r7, #14
.L_skip_5:
    movs	r5, #64
    add	r0, r5, #0
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r0, =CARD_ORD_5267
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r3, r0, #0
    movs	r0, #24
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    add	r7, #14
.L_skip_6:
    ldr	r2, =Duelist_hino_kagu_tsuchi_active
    add	r1, r6, r2
    add	r0, r5, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r0, =CARD_ORD_5550
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r3, r0, #0
    movs	r0, #24
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    add	r7, #14
.L_skip_7:
    ldr	r0, =Duelist_countdown_active
    add	r4, r6, r0
    movs	r0, #4
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r0, =CARD_BURST_STREAM_OF_DESTRUCTION
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r3, r0, #0
    movs	r0, #24
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    add	r7, #14
.L_skip_8:
    add	r0, r5, #0
    ldrb	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r0, =CARD_MOKEY_MOKEY_SMACKDOWN
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r3, r0, #0
    movs	r0, #24
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    add	r7, #14
.L_skip_9:
    movs	r0, #128
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r0, =CARD_THREATENING_ROAR
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r3, r0, #0
    movs	r0, #24
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    add	r7, #14
.L_skip_10:
    ldr	r0, =Duelist_deck_devastation_virus_turns
    add	r4, r6, r0
    movs	r0, #7
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r0, =CARD_ORD_6284
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r3, r0, #0
    movs	r0, #24
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    add	r7, #14
.L_skip_11:
    movs	r0, #8
    ldrb	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r0, =CARD_WINGED_KURIBOH
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r3, r0, #0
    movs	r0, #24
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    add	r7, #14
.L_skip_12:
    movs	r0, #16
    ldrb	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_13
    ldr	r0, =CARD_KAMINOTE_BLOW
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r3, r0, #0
    movs	r0, #24
    add	r1, r7, #0
    movs	r2, #7
    bl	DrawText
    add	r7, #14
.L_skip_13:
    add	r7, #4
.L_skip_2:
    ldr	r0, =Duelist
    mov	r8, r0
    ldr	r6, =DUELIST_SIZE + Duelist_total_damage
    add	r6, r8
    ldr	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_skip_14
    ldr	r5, =TEXT_OUTLINE | TEXT_WHITE
    ldr	r4, =str_total_damage_dealt_to_opponent
    movs	r0, #10
    add	r1, r7, #0
    add	r2, r5, #0
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    add	r7, #14
    ldr	r3, [r6, #0]
    movs	r0, #204
    add	r1, r7, #0
    add	r2, r5, #0
    bl	DrawSjisNumber
    ldr	r3, [r6, #0]
    movs	r0, #204
    add	r1, r7, #0
    movs	r2, #1
    bl	DrawSjisNumber
    add	r7, #16
.L_skip_14:
    ldr	r6, =DUELIST_SIZE + Duelist_battle_damage
    add	r6, r8
    ldr	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_skip_15
    ldr	r5, =TEXT_OUTLINE | TEXT_WHITE
    ldr	r4, =str_total_damage_dealt_in_battle
    movs	r0, #10
    add	r1, r7, #0
    add	r2, r5, #0
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    add	r7, #14
    ldr	r3, [r6, #0]
    movs	r0, #204
    add	r1, r7, #0
    add	r2, r5, #0
    bl	DrawSjisNumber
    ldr	r3, [r6, #0]
    movs	r0, #204
    add	r1, r7, #0
    movs	r2, #1
    bl	DrawSjisNumber
    add	r7, #16
.L_skip_15:
    ldr	r6, =DUELIST_SIZE + Duelist_monsters_destroyed
    add	r6, r8
    ldrh	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_skip_16
    ldr	r5, =TEXT_OUTLINE | TEXT_WHITE
    ldr	r4, =str_of_opponents_monsters_destroyed
    movs	r0, #10
    add	r1, r7, #0
    add	r2, r5, #0
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    add	r7, #14
    ldrh	r3, [r6, #0]
    movs	r0, #204
    add	r1, r7, #0
    add	r2, r5, #0
    bl	DrawSjisNumber
    ldrh	r3, [r6, #0]
    movs	r0, #204
    add	r1, r7, #0
    movs	r2, #1
    bl	DrawSjisNumber
    add	r7, #16
.L_skip_16:
    ldr	r6, =DUELIST_SIZE + Duelist_monsters_destroyed_in_battle
    add	r6, r8
    ldrh	r0, [r6, #0]
    cmp	r0, #0
    beq	.L_skip_17
    ldr	r5, =TEXT_OUTLINE | TEXT_WHITE
    ldr	r4, =str_of_monsters_destroyed_in_battle
    movs	r0, #10
    add	r1, r7, #0
    add	r2, r5, #0
    add	r3, r4, #0
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r4, #0
    bl	DrawText
    add	r7, #14
    ldrh	r3, [r6, #0]
    movs	r0, #204
    add	r1, r7, #0
    add	r2, r5, #0
    bl	DrawSjisNumber
    ldrh	r3, [r6, #0]
    movs	r0, #204
    add	r1, r7, #0
    movs	r2, #1
    bl	DrawSjisNumber
    add	r7, #16
.L_skip_17:
    ldr	r1, =Duelist_countdown_active
    add	r1, r8
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_18
    b	.L_skip_19
.L_skip_18:
    mov	r4, sp
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_20
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_20
    ldr	r0, =CARD_FINAL_COUNTDOWN
    bl	CardIdToNumber
    b	.L_skip_21
    .ltorg
.L_skip_21:
    ldr	r1, =card_name_offsets_jp
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_22
    .ltorg
.L_skip_20:
    ldr	r0, =CARD_FINAL_COUNTDOWN
    bl	CardIdToNumber
.ifdef REGION_JP
    ldr	r1, =card_name_offsets
.else
    ldr	r1, =card_name_offsets - 0x4
.endif
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_22:
    add	r1, r1, r0
    add	r0, r4, #0
    bl	StrCopy
    ldr	r1, =str_item_12
    mov	r0, sp
    bl	StrCat
    ldr	r5, =ui_you
    mov	r0, sp
    add	r1, r5, #0
    bl	StrCat
    ldr	r1, =str_item_11
    mov	r0, sp
    bl	StrCat
    ldr	r6, =TEXT_OUTLINE | TEXT_WHITE
    movs	r0, #10
    add	r1, r7, #0
    add	r2, r6, #0
    mov	r3, sp
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    mov	r3, sp
    bl	DrawText
    add	r7, #14
    movs	r1, #202
    mov	r8, r1
    ldr	r1, =Duelist
    ldr	r2, =Duelist_piercing_damage
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #4
    ldr	r0, =Duelist_countdown_active
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #4
    orr	r0, r2
    cmp	r0, #1
    bhi	.L_skip_23
.ifdef REGION_JP
    add	r5, #18
.else
    add	r5, #20
.endif
    add	r0, r5, #0
    bl	GetTextWidth
    movs	r4, #214
    sub	r0, r4, r0
    add	r1, r7, #0
    add	r2, r6, #0
    add	r3, r5, #0
    bl	DrawText
    add	r0, r5, #0
    bl	GetTextWidth
    sub	r4, r4, r0
    add	r0, r4, #0
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	DrawText
    add	r0, r5, #0
    bl	GetTextWidth
    mov	r1, r8
    sub	r1, r1, r0
    mov	r8, r1
    b	.L_skip_24
    .ltorg
.L_skip_23:
.ifdef REGION_JP
    add	r5, #30
.else
    add	r5, #34
.endif
    add	r0, r5, #0
    bl	GetTextWidth
    movs	r4, #214
    sub	r0, r4, r0
    add	r1, r7, #0
    add	r2, r6, #0
    add	r3, r5, #0
    bl	DrawText
    add	r0, r5, #0
    bl	GetTextWidth
    sub	r4, r4, r0
    add	r0, r4, #0
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	DrawText
    add	r0, r5, #0
    bl	GetTextWidth
    mov	r2, r8
    sub	r2, r2, r0
    mov	r8, r2
.L_skip_24:
    ldr	r2, =TEXT_OUTLINE | TEXT_WHITE
    ldr	r5, =Duelist
    ldr	r0, =Duelist_piercing_damage
    add	r6, r5, r0
    ldrb	r1, [r6, #0]
    lsr	r0, r1, #4
    ldr	r1, =Duelist_countdown_active
    add	r5, r5, r1
    movs	r4, #1
    add	r3, r4, #0
    ldrb	r1, [r5, #0]
    and	r3, r1
    lsl	r3, r3, #4
    orr	r3, r0
    mov	r0, r8
    add	r1, r7, #0
    bl	DrawSjisNumber
    ldrb	r6, [r6, #0]
    lsr	r0, r6, #4
    ldrb	r5, [r5, #0]
    and	r4, r5
    lsl	r4, r4, #4
    orr	r4, r0
    mov	r0, r8
    add	r1, r7, #0
    movs	r2, #1
    add	r3, r4, #0
    bl	DrawSjisNumber
    add	r7, #16
.L_skip_19:
    ldr	r1, =Duelist
    ldr	r2, =DUELIST_SIZE + Duelist_countdown_active
    add	r1, r1, r2
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_25
    b	.L_skip_26
.L_skip_25:
    mov	r4, sp
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_27
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_27
    ldr	r0, =CARD_FINAL_COUNTDOWN
    bl	CardIdToNumber
    ldr	r1, =card_name_offsets_jp
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_28
    .ltorg
.L_skip_27:
    ldr	r0, =CARD_FINAL_COUNTDOWN
    bl	CardIdToNumber
.ifdef REGION_JP
    ldr	r1, =card_name_offsets
.else
    ldr	r1, =card_name_offsets - 0x4
.endif
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_28:
    add	r1, r1, r0
    add	r0, r4, #0
    bl	StrCopy
    ldr	r1, =str_item_12
    mov	r0, sp
    bl	StrCat
    ldr	r5, =ui_opponent
    mov	r0, sp
    add	r1, r5, #0
    bl	StrCat
    ldr	r1, =str_item_11
    mov	r0, sp
    bl	StrCat
    ldr	r6, =TEXT_OUTLINE | TEXT_WHITE
    movs	r0, #10
    add	r1, r7, #0
    add	r2, r6, #0
    mov	r3, sp
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    mov	r3, sp
    bl	DrawText
    add	r7, #14
    movs	r0, #202
    mov	r8, r0
    ldr	r1, =Duelist
    ldr	r2, =DUELIST_SIZE + Duelist_piercing_damage
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #4
    ldr	r0, =DUELIST_SIZE + Duelist_countdown_active
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #4
    orr	r0, r2
    cmp	r0, #1
    bhi	.L_skip_29
.ifdef REGION_JP
    add	r5, #24
.else
    add	r5, #30
.endif
    add	r0, r5, #0
    bl	GetTextWidth
    movs	r4, #214
    sub	r0, r4, r0
    add	r1, r7, #0
    add	r2, r6, #0
    add	r3, r5, #0
    bl	DrawText
    add	r0, r5, #0
    bl	GetTextWidth
    sub	r4, r4, r0
    add	r0, r4, #0
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	DrawText
    add	r0, r5, #0
    bl	GetTextWidth
    mov	r1, r8
    sub	r1, r1, r0
    mov	r8, r1
    b	.L_skip_30
    .ltorg
.L_skip_29:
.ifdef REGION_JP
    add	r5, #36
.else
    add	r5, #44
.endif
    add	r0, r5, #0
    bl	GetTextWidth
    movs	r4, #214
    sub	r0, r4, r0
    add	r1, r7, #0
    add	r2, r6, #0
    add	r3, r5, #0
    bl	DrawText
    add	r0, r5, #0
    bl	GetTextWidth
    sub	r4, r4, r0
    add	r0, r4, #0
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	DrawText
    add	r0, r5, #0
    bl	GetTextWidth
    mov	r2, r8
    sub	r2, r2, r0
    mov	r8, r2
.L_skip_30:
    ldr	r2, =TEXT_OUTLINE | TEXT_WHITE
    ldr	r5, =Duelist
    ldr	r0, =DUELIST_SIZE + Duelist_piercing_damage
    add	r6, r5, r0
    ldrb	r1, [r6, #0]
    lsr	r0, r1, #4
    ldr	r1, =DUELIST_SIZE + Duelist_countdown_active
    add	r5, r5, r1
    movs	r4, #1
    add	r3, r4, #0
    ldrb	r1, [r5, #0]
    and	r3, r1
    lsl	r3, r3, #4
    orr	r3, r0
    mov	r0, r8
    add	r1, r7, #0
    bl	DrawSjisNumber
    ldrb	r6, [r6, #0]
    lsr	r0, r6, #4
    ldrb	r5, [r5, #0]
    and	r4, r5
    lsl	r4, r4, #4
    orr	r4, r0
    mov	r0, r8
    add	r1, r7, #0
    movs	r2, #2
    add	r3, r4, #0
    bl	DrawSjisNumber
    add	r7, #16
.L_skip_26:
    ldr	r1, =Duelist
    ldr	r2, =Duelist_blocked_monster_zones
    add	r1, r1, r2
    movs	r0, #224
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_31
    b	.L_skip_32
.L_skip_31:
    mov	r4, sp
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_33
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_33
    ldr	r0, =CARD_ORD_4667
    bl	CardIdToNumber
    ldr	r1, =card_name_offsets_jp
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_34
    .ltorg
.L_skip_33:
    ldr	r0, =CARD_ORD_4667
    bl	CardIdToNumber
.ifdef REGION_JP
    ldr	r1, =card_name_offsets
.else
    ldr	r1, =card_name_offsets - 0x4
.endif
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_34:
    add	r1, r1, r0
    add	r0, r4, #0
    bl	StrCopy
    ldr	r1, =str_item_12
    mov	r0, sp
    bl	StrCat
    ldr	r5, =ui_you
    mov	r0, sp
    add	r1, r5, #0
    bl	StrCat
    ldr	r1, =str_item_11
    mov	r0, sp
    bl	StrCat
    ldr	r6, =TEXT_OUTLINE | TEXT_WHITE
    movs	r0, #10
    add	r1, r7, #0
    add	r2, r6, #0
    mov	r3, sp
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    mov	r3, sp
    bl	DrawText
    add	r7, #14
    movs	r0, #202
    mov	r8, r0
    ldr	r0, =Duelist
    ldr	r1, =Duelist_blocked_monster_zones
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #5
    cmp	r0, #1
    bhi	.L_skip_35
.ifdef REGION_JP
    add	r5, #18
.else
    add	r5, #20
.endif
    add	r0, r5, #0
    bl	GetTextWidth
    movs	r4, #214
    sub	r0, r4, r0
    add	r1, r7, #0
    add	r2, r6, #0
    add	r3, r5, #0
    bl	DrawText
    add	r0, r5, #0
    bl	GetTextWidth
    sub	r4, r4, r0
    add	r0, r4, #0
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	DrawText
    add	r0, r5, #0
    bl	GetTextWidth
    mov	r2, r8
    sub	r2, r2, r0
    mov	r8, r2
    b	.L_skip_36
    .ltorg
.L_skip_35:
.ifdef REGION_JP
    add	r5, #30
.else
    add	r5, #34
.endif
    add	r0, r5, #0
    bl	GetTextWidth
    movs	r4, #214
    sub	r0, r4, r0
    add	r1, r7, #0
    add	r2, r6, #0
    add	r3, r5, #0
    bl	DrawText
    add	r0, r5, #0
    bl	GetTextWidth
    sub	r4, r4, r0
    add	r0, r4, #0
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	DrawText
    add	r0, r5, #0
    bl	GetTextWidth
    mov	r1, r8
    sub	r1, r1, r0
    mov	r8, r1
.L_skip_36:
    ldr	r2, =TEXT_OUTLINE | TEXT_WHITE
    ldr	r4, =Duelist
    ldr	r0, =Duelist_blocked_monster_zones
    add	r4, r4, r0
    ldrb	r1, [r4, #0]
    lsr	r3, r1, #5
    mov	r0, r8
    add	r1, r7, #0
    bl	DrawSjisNumber
    ldrb	r4, [r4, #0]
    lsr	r3, r4, #5
    mov	r0, r8
    add	r1, r7, #0
    movs	r2, #1
    bl	DrawSjisNumber
    add	r7, #16
.L_skip_32:
    ldr	r1, =Duelist
    ldr	r2, =DUELIST_SIZE + Duelist_blocked_monster_zones
    add	r1, r1, r2
    movs	r0, #224
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_37
    b	.L_skip_38
.L_skip_37:
    mov	r4, sp
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_39
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_39
    ldr	r0, =CARD_ORD_4667
    bl	CardIdToNumber
    ldr	r1, =card_name_offsets_jp
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_40
    .ltorg
.L_skip_39:
    ldr	r0, =CARD_ORD_4667
    bl	CardIdToNumber
.ifdef REGION_JP
    ldr	r1, =card_name_offsets
.else
    ldr	r1, =card_name_offsets - 0x4
.endif
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_40:
    add	r1, r1, r0
    add	r0, r4, #0
    bl	StrCopy
    ldr	r1, =str_item_12
    mov	r0, sp
    bl	StrCat
    ldr	r5, =ui_opponent
    mov	r0, sp
    add	r1, r5, #0
    bl	StrCat
    ldr	r1, =str_item_11
    mov	r0, sp
    bl	StrCat
    ldr	r6, =TEXT_OUTLINE | TEXT_WHITE
    movs	r0, #10
    add	r1, r7, #0
    add	r2, r6, #0
    mov	r3, sp
    bl	DrawText
    movs	r0, #10
    add	r1, r7, #0
    movs	r2, #8
    mov	r3, sp
    bl	DrawText
    add	r7, #14
    movs	r0, #202
    mov	r8, r0
    ldr	r0, =Duelist
    ldr	r1, =DUELIST_SIZE + Duelist_blocked_monster_zones
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #5
    cmp	r0, #1
    bhi	.L_skip_41
.ifdef REGION_JP
    add	r5, #24
.else
    add	r5, #30
.endif
    add	r0, r5, #0
    bl	GetTextWidth
    movs	r4, #214
    sub	r0, r4, r0
    add	r1, r7, #0
    add	r2, r6, #0
    add	r3, r5, #0
    bl	DrawText
    add	r0, r5, #0
    bl	GetTextWidth
    sub	r4, r4, r0
    add	r0, r4, #0
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	DrawText
    add	r0, r5, #0
    bl	GetTextWidth
    mov	r2, r8
    sub	r2, r2, r0
    mov	r8, r2
    b	.L_skip_42
    .ltorg
.L_skip_41:
.ifdef REGION_JP
    add	r5, #36
.else
    add	r5, #44
.endif
    add	r0, r5, #0
    bl	GetTextWidth
    movs	r4, #214
    sub	r0, r4, r0
    add	r1, r7, #0
    add	r2, r6, #0
    add	r3, r5, #0
    bl	DrawText
    add	r0, r5, #0
    bl	GetTextWidth
    sub	r4, r4, r0
    add	r0, r4, #0
    add	r1, r7, #0
    movs	r2, #8
    add	r3, r5, #0
    bl	DrawText
    add	r0, r5, #0
    bl	GetTextWidth
    mov	r1, r8
    sub	r1, r1, r0
    mov	r8, r1
.L_skip_42:
    ldr	r2, =TEXT_OUTLINE | TEXT_WHITE
    ldr	r4, =Duelist
    ldr	r0, =DUELIST_SIZE + Duelist_blocked_monster_zones
    add	r4, r4, r0
    ldrb	r1, [r4, #0]
    lsr	r3, r1, #5
    mov	r0, r8
    add	r1, r7, #0
    bl	DrawSjisNumber
    ldrb	r4, [r4, #0]
    lsr	r3, r4, #5
    mov	r0, r8
    add	r1, r7, #0
    movs	r2, #2
    bl	DrawSjisNumber
    add	r7, #16
.L_skip_38:
    bl	CopyResultCanvasToBg
    add	r0, r7, #0
    add	sp, #256
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
