.file "selectTargetGraveyardCard.S"
.thumb
SelectTargetGraveyardCard:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #128
    add	r6, r0, #0
    ldrb	r1, [r6, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r6, #8]
    and	r0, r1
    strb	r0, [r6, #8]
    ldr	r3, =Duelist
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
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
    lsr	r0, r0, #17
    movs	r1, #0
    bl	PickListCardForAi
    cmp	r0, #0
    bne	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    ldr	r4, =DuelState
    ldr	r1, [r4, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r0, #2
    bl	QueueActionParam
    ldr	r1, [r4, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    add	r0, r6, #0
    bl	AddEffectTarget
    b	.L_skip_3
    .ltorg
.L_skip:
    ldr	r0, =EffectContext
    movs	r2, #248
    lsl	r2, r2, #3
    add	r2, r2, r0
    mov	r8, r2
    ldr	r0, [r2, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #1
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    cmp	r0, #1
    bgt	.L_skip_6
    cmp	r0, #0
    beq	.L_skip_7
    b	.L_skip_8
    .ltorg
.L_skip_6:
    cmp	r0, #2
    bne	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    b	.L_skip_8
.L_skip_7:
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r6, #8]
    and	r0, r2
    strb	r0, [r6, #8]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =card_number_to_id
    mov	sl, r1
    ldr	r2, =Duelist
    mov	r9, r2
    ldrh	r1, [r6, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    movs	r4, #127
    add	r1, r4, #0
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r5, #128
    add	r1, r5, #0
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r7, =DUELIST_SIZE
    mul	r1, r7
    add	r2, r2, r1
    add	r2, r9
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, sl
    ldrh	r1, [r1, #0]
    movs	r2, #0
    bl	CountEffectCandidates
    cmp	r0, #0
    bne	.L_skip_11
    b	.L_skip_3
.L_skip_11:
    movs	r0, #1
    ldrb	r2, [r6, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_12
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r1, r2, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    movs	r1, #0
    bl	PickListCardForAi
    cmp	r0, #0
    bne	.L_skip_13
    b	.L_skip_3
.L_skip_13:
    mov	r1, r8
    ldr	r0, [r1, #0]
    ldr	r1, =0xFFFC03FF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #4
    orr	r0, r1
    mov	r2, r8
    b	.L_skip_14
    .ltorg
.L_skip_12:
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r1, r2, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_SAGES_STONE
    cmp	r1, r0
    bgt	.L_skip_15
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_16
    b	.L_skip_17
.L_skip_16:
    ldr	r0, =CARD_CALL_OF_THE_HAUNTED
    cmp	r1, r0
    bne	.L_skip_18
    b	.L_skip_19
.L_skip_18:
    cmp	r1, r0
    bgt	.L_skip_20
    ldr	r0, =CARD_MAGICIAN_OF_FAITH
    cmp	r1, r0
    bne	.L_skip_21
    b	.L_skip_22
.L_skip_21:
    cmp	r1, r0
    bgt	.L_skip_23
    ldr	r0, =CARD_MASK_OF_DARKNESS
    cmp	r1, r0
    bne	.L_skip_24
    b	.L_skip_25
.L_skip_24:
    add	r0, #216
    b	.L_skip_26
    .ltorg
.L_skip_23:
    ldr	r0, =CARD_MONSTER_REBORN
    cmp	r1, r0
    bne	.L_skip_27
    b	.L_skip_19
.L_skip_27:
    cmp	r1, r0
    bgt	.L_skip_28
    sub	r0, #86
    b	.L_skip_29
    .ltorg
.L_skip_28:
    ldr	r0, =0x00001366
    b	.L_skip_29
    .ltorg
.L_skip_20:
    ldr	r0, =CARD_GRAVEKEEPERS_SPY
    cmp	r1, r0
    bne	.L_skip_30
    b	.L_skip_17
.L_skip_30:
    cmp	r1, r0
    bgt	.L_skip_31
    sub	r0, #150
    cmp	r1, r0
    bne	.L_skip_32
    b	.L_skip_33
.L_skip_32:
    cmp	r1, r0
    bgt	.L_skip_34
    sub	r0, #5
    cmp	r1, r0
    bne	.L_skip_35
    b	.L_skip_22
.L_skip_35:
    b	.L_skip_36
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_34:
    ldr	r0, =CARD_HIDDEN_SOLDIER
    cmp	r1, r0
    bne	.L_skip_37
    b	.L_skip_38
.L_skip_37:
    b	.L_skip_36
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_31:
    ldr	r0, =CARD_MIRACLE_RESTORING
    cmp	r1, r0
    bne	.L_skip_39
    b	.L_skip_19
.L_skip_39:
    cmp	r1, r0
    bgt	.L_skip_40
    sub	r0, #75
    b	.L_skip_29
    .ltorg
.L_skip_40:
    ldr	r0, =0x00001642
    b	.L_skip_26
    .ltorg
.L_skip_15:
    movs	r0, #193
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_19
    cmp	r1, r0
    bgt	.L_skip_41
    ldr	r0, =CARD_ULTRA_EVOLUTION_PILL
    cmp	r1, r0
    bne	.L_skip_42
    b	.L_skip_43
.L_skip_42:
    cmp	r1, r0
    bgt	.L_skip_44
    sub	r0, #61
    cmp	r1, r0
    beq	.L_skip_17
    cmp	r1, r0
    bgt	.L_skip_45
    sub	r0, #22
    cmp	r1, r0
    beq	.L_skip_46
    b	.L_skip_36
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_45:
    ldr	r0, =0x00001713
    b	.L_skip_26
    .ltorg
.L_skip_44:
    ldr	r0, =CARD_SOUL_RESURRECTION
    cmp	r1, r0
    beq	.L_skip_19
    cmp	r1, r0
    bgt	.L_skip_47
    sub	r0, #34
    b	.L_skip_26
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_47:
    ldr	r0, =0x000017D5
    b	.L_skip_26
    .ltorg
.L_skip_41:
    ldr	r0, =CARD_RE_FUSION
    cmp	r1, r0
    bgt	.L_skip_48
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_19
    sub	r0, #6
    cmp	r1, r0
    beq	.L_skip_33
    cmp	r1, r0
    bgt	.L_skip_49
    sub	r0, #53
    cmp	r1, r0
    beq	.L_skip_50
    b	.L_skip_36
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_49:
    ldr	r0, =0x0000187E
    b	.L_skip_26
    .ltorg
.L_skip_48:
    ldr	r0, =CARD_D_D_M_DIFFERENT_DIMENSION_MASTER
    cmp	r1, r0
    beq	.L_skip_17
    cmp	r1, r0
    bgt	.L_skip_51
    sub	r0, #74
.L_skip_26:
    cmp	r1, r0
    beq	.L_skip_17
    b	.L_skip_36
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_51:
    ldr	r0, =0x00001927
.L_skip_29:
    cmp	r1, r0
    beq	.L_skip_19
    b	.L_skip_36
    .ltorg
.L_skip_25:
    ldr	r0, =str_select_trap_card_in_the_list_to_add_to_y
    bl	AskQuestion
    b	.L_skip_52
    .ltorg
.L_skip_22:
    ldr	r0, =str_select_spell_card_in_the_list_to_add_to
    bl	AskQuestion
    b	.L_skip_52
    .ltorg
.L_skip_17:
    ldr	r0, =str_select_monster_in_the_list_to_special_su_3
    bl	AskQuestion
    b	.L_skip_52
    .ltorg
.L_skip_19:
    ldr	r0, =str_select_monster_in_the_list_to_special_su
    bl	AskQuestion
    b	.L_skip_52
    .ltorg
.L_skip_33:
    ldr	r0, =str_select_card_to_add_to_the_deck
    bl	AskQuestion
    b	.L_skip_52
    .ltorg
.L_skip_50:
    ldr	r1, =str_select_6_d_7_cards_in_the_list_to_add_to
    mov	r0, sp
    movs	r2, #1
    bl	ReplaceNumberInTemplate
    b	.L_skip_53
    .ltorg
.L_skip_46:
    ldr	r0, =str_select_card_in_the_list_to_remove_from_t
    bl	AskQuestion
    b	.L_skip_52
    .ltorg
.L_skip_43:
    ldr	r1, =str_select_5_s_7_monster_to_special_summon_f
.ifdef REGION_JP
    ldr	r0, =0x00003AEC
.else
    ldr	r0, =0x00003976
.endif
    b	.L_skip_54
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_38:
    ldr	r1, =str_select_5_s_7_monster_to_special_summon_f
.ifdef REGION_JP
    ldr	r0, =0x00003B7C
.else
    ldr	r0, =0x00003A1C
.endif
.L_skip_54:
    add	r2, r1, r0
    mov	r0, sp
    bl	ReplaceStringInTemplate2
.L_skip_53:
    mov	r0, sp
    bl	AskQuestion
    b	.L_skip_52
    .ltorg
.L_skip_36:
    ldr	r0, =str_select_target_card_from_list
    bl	AskQuestion
.L_skip_52:
    ldr	r2, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r2, r2, r1
    ldr	r3, [r2, #0]
    lsl	r1, r3, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r3
    orr	r0, r1
.L_skip_14:
    str	r0, [r2, #0]
    movs	r0, #0
    b	.L_skip_55
    .ltorg
.L_skip_5:
    lsl	r0, r1, #31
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
    movs	r1, #18
    movs	r3, #0
    bl	FusionSummonDialogue
    b	.L_skip_56
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r0, =DuelState
    ldr	r1, [r0, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r0, #2
    bl	QueueActionParam
.L_skip_56:
    mov	r0, r8
    ldr	r2, [r0, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    mov	r1, r8
    str	r0, [r1, #0]
    movs	r0, #0
    b	.L_skip_55
    .ltorg
.L_skip_8:
    ldr	r0, .L_pool_1
    ldr	r1, [r0, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    add	r0, r6, #0
    bl	AddEffectTarget
.L_skip_3:
    movs	r0, #1
.L_skip_55:
    add	sp, #128
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
.L_pool_1:
    .word DuelState
