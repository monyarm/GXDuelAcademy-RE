.file "runStandbyPhase.S"
.thumb
RunStandbyPhase:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r4, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r6, r4, r0
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #30
    lsr	r7, r0, #31
    bl	HandleWinCondition
    add	r2, r0, #0
    cmp	r2, #0
    beq	.L_skip
    ldr	r2, =EffectContext
    movs	r5, #241
    lsl	r5, r5, #3
    add	r3, r2, r5
    movs	r1, #1
    add	r0, r1, #0
    ldrb	r5, [r3, #0]
    and	r0, r5
    strb	r0, [r3, #0]
    ldr	r0, =EffectContext_chain + CardChain_initial_length
    add	r3, r2, r0
    movs	r0, #0
    strb	r0, [r3, #0]
    ldr	r5, =EffectContext_chain + CardChain_last_link_player
    add	r3, r2, r5
    add	r0, r1, #0
    ldrb	r5, [r3, #0]
    and	r0, r5
    strb	r0, [r3, #0]
    ldr	r3, =EffectContext_unused_7CC_0
    add	r0, r2, r3
    ldrb	r5, [r0, #0]
    and	r1, r5
    strb	r1, [r0, #0]
    ldr	r0, =EffectContext_unused_7BC_0
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, =~EffectContext_respond_step_MASK
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =DuelProgress
    ldr	r0, =0xFFFFFE01
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #18
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r4, r3
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_state_MASK
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r5, =TargetSelect - Duelist + TargetSelect_phase_frames
    add	r1, r4, r5
    ldr	r0, =~TargetSelect_phase_frames_MASK
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
.L_F_08065342:
    movs	r0, #0
    bl	.L_F_08065BE4
    .ltorg
.L_skip:
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r5, r4, r3
    ldr	r3, [r5, #0]
    lsl	r0, r3, #9
    lsr	r1, r0, #24
    cmp	r1, #12
    bgt	.L_skip_6
    cmp	r1, #10
    blt	.L_skip_2
    b	.L_skip_46
.L_skip_2:
    cmp	r1, #1
    beq	.L_skip_18
    cmp	r1, #1
    bgt	.L_skip_3
    cmp	r1, #0
    beq	.L_skip_13
    bl	.L_F_08065BE2
    .ltorg
.L_skip_3:
    cmp	r1, #2
    bne	.L_skip_4
    b	.L_skip_26
.L_skip_4:
    cmp	r1, #3
    bne	.L_skip_5
    b	.L_skip_31
.L_skip_5:
    bl	.L_F_08065BE2
.L_skip_6:
    cmp	r1, #110
    bne	.L_skip_7
    b	.L_skip_51
.L_skip_7:
    cmp	r1, #110
    bgt	.L_skip_10
    cmp	r1, #100
    bne	.L_skip_8
    b	.L_skip_47
.L_skip_8:
    cmp	r1, #101
    bne	.L_skip_9
    b	.L_skip_49
.L_skip_9:
    bl	.L_F_08065BE2
.L_skip_10:
    cmp	r1, #111
    bne	.L_skip_11
    b	.L_skip_52
.L_skip_11:
    cmp	r1, #200
    bne	.L_skip_12
    bl	.L_F_08065BDC
.L_skip_12:
    bl	.L_F_08065BE2
.L_skip_13:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #30
    lsr	r0, r0, #31
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r0, r0, r4
    sub	r1, #98
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_15
    movs	r0, #46
    cmp	r7, #0
    beq	.L_skip_14
    ldr	r0, =ACTION_PLAYER_1 | ACTION_SKIP_STANDBY
.L_skip_14:
    movs	r1, #0
    bl	QueueActionParam
    ldr	r0, [r5, #0]
    ldr	r1, =~TargetSelect_phase_state_MASK
    and	r0, r1
    movs	r1, #200
    lsl	r1, r1, #15
    b	.L_skip_17
    .ltorg
.L_skip_15:
    movs	r0, #22
    cmp	r7, #0
    beq	.L_skip_16
    ldr	r0, =ACTION_PLAYER_1 | ACTION_ENTER_STANDBY_PHASE
.L_skip_16:
    bl	QueueAction
    ldr	r2, [r5, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =~TargetSelect_phase_state_MASK
    and	r0, r2
.L_skip_17:
    orr	r0, r1
    str	r0, [r5, #0]
    b	.L_F_08065342
    .ltorg
.L_skip_18:
    ldr	r0, =EffectContext
    ldr	r3, =EffectContext_order_count
    add	r1, r0, r3
    strb	r2, [r1, #0]
    movs	r5, #0
    mov	ip, r0
    ldr	r7, =Duelist
    ldr	r0, =card_number_to_id
    mov	r9, r0
    mov	r8, ip
    add	r4, r1, #0
.L_loop:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r5, r0
    ldr	r2, =TargetSelect - Duelist
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_24
    movs	r1, #127
    and	r1, r3
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_24
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r1, r0, r7
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_24
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_MASK_OF_BRUTALITY
    cmp	r1, r0
    beq	.L_skip_23
    cmp	r1, r0
    bgt	.L_skip_20
    sub	r0, #148
    cmp	r1, r0
    beq	.L_skip_23
    cmp	r1, r0
    bgt	.L_skip_19
    sub	r0, #22
    b	.L_skip_21
    .ltorg
.L_skip_19:
    ldr	r0, =CARD_ORD_4993
    b	.L_skip_21
    .ltorg
.L_skip_20:
    ldr	r0, =CARD_THE_UNFRIENDLY_AMAZON
    cmp	r1, r0
    beq	.L_skip_23
    cmp	r1, r0
    bgt	.L_skip_22
    sub	r0, #81
.L_skip_21:
    cmp	r1, r0
    beq	.L_skip_23
    b	.L_skip_24
    .ltorg
.L_skip_22:
    ldr	r0, =CARD_ORD_5402
    cmp	r1, r0
    beq	.L_skip_23
    ldr	r0, =CARD_ARMOR_EXE
    cmp	r1, r0
    bne	.L_skip_24
.L_skip_23:
    ldr	r0, =EffectContext_order_locations
    add	r0, r8
    ldrb	r1, [r4, #0]
    add	r0, r1, r0
    strb	r3, [r0, #0]
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
.L_skip_24:
    add	r5, #1
    cmp	r5, #10
    ble	.L_loop
    ldr	r0, =EffectContext_order_count
    add	r0, ip
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_28
    cmp	r0, #1
    bls	.L_skip_25
    ldr	r0, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r1, r0, r2
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_25
    ldr	r0, =str_you_have_multiple_cards_on_the_field_wit
    bl	AskQuestion
    ldr	r3, =Duelist
    ldr	r5, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r3, r5
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_state_MASK
    and	r0, r1
    movs	r1, #200
    lsl	r1, r1, #14
    b	.L_skip_55
    .ltorg
.L_skip_25:
    ldr	r0, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r3, r0, r1
    b	.L_skip_29
    .ltorg
.L_skip_26:
    ldr	r1, =EffectContext
    ldr	r2, =EffectContext_order_count
    add	r3, r1, r2
    ldrb	r2, [r3, #0]
    ldr	r5, =EffectContext_unused_915
    add	r0, r1, r5
    strb	r2, [r0, #0]
    movs	r5, #0
    mov	ip, r1
    ldr	r0, =Duelist
    mov	sl, r0
    mov	r9, r6
    ldr	r1, =card_number_to_id
    mov	r8, r1
    ldr	r2, =TargetSelect - Duelist
    add	r7, r0, r2
    ldr	r6, =EffectContext_order_locations
    add	r6, ip
.L_loop_2:
    mov	r1, r9
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    movs	r0, #11
    mul	r0, r1
    add	r0, r5, r0
    add	r0, r0, r7
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_27
    movs	r1, #127
    and	r1, r4
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_27
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    mov	r2, sl
    add	r1, r0, r2
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_27
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldr	r1, =CARD_ARMOR_EXE
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_27
    ldrb	r1, [r3, #0]
    add	r0, r1, r6
    strb	r4, [r0, #0]
    ldrb	r0, [r3, #0]
    add	r0, #1
    strb	r0, [r3, #0]
.L_skip_27:
    add	r5, #1
    cmp	r5, #10
    ble	.L_loop_2
    ldr	r0, =EffectContext_order_count
    add	r0, ip
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_30
.L_skip_28:
    ldr	r2, =Duelist
    ldr	r5, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r3, r2, r5
.L_skip_29:
    ldr	r2, [r3, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =~TargetSelect_phase_state_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_F_08065342
    .ltorg
.L_skip_30:
    ldr	r0, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r0, r1
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_state_MASK
    and	r0, r1
    movs	r1, #220
    lsl	r1, r1, #14
    b	.L_skip_55
    .ltorg
.L_skip_31:
    ldr	r1, =EffectContext
    ldr	r3, =EffectContext_order_count
    add	r0, r1, r3
    strb	r2, [r0, #0]
    movs	r5, #0
    add	r7, r4, #0
    add	r6, r0, #0
    ldr	r0, =EffectContext_order_locations
    add	r0, r0, r1
    mov	r8, r0
.L_loop_3:
    ldr	r1, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r0, r7, r1
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #30
    lsr	r1, r3, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r5, r0
    ldr	r2, =TargetSelect - Duelist
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_32
    movs	r1, #127
    and	r1, r4
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_32
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_32
    lsr	r0, r3, #31
    add	r1, r4, #0
    bl	CanActivateInStandbyPhase
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_32
    ldrb	r0, [r6, #0]
    add	r0, r8
    strb	r4, [r0, #0]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
.L_skip_32:
    add	r5, #1
    cmp	r5, #10
    ble	.L_loop_3
    movs	r5, #0
    ldr	r3, =Duelist
    mov	r9, r3
    ldr	r1, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r0, r9
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    bge	.L_skip_37
    add	r6, r3, #0
    add	r7, r2, #0
    ldr	r3, =EffectContext
    mov	sl, r3
    ldr	r0, =EffectContext_order_count
    add	r0, sl
    mov	r8, r0
.L_loop_4:
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    lsl	r4, r0, #30
    lsr	r0, r4, #31
    mul	r0, r7
    add	r0, r5, r0
    ldr	r2, =Duelist_graveyard
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    movs	r0, #0
    mov	ip, r0
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r3, #7
    mul	r1, r7
    add	r0, r0, r1
    add	r0, r0, r6
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_MARIE_THE_FALLEN_ONE
    cmp	r1, r0
    beq	.L_skip_35
    cmp	r1, r0
    bgt	.L_skip_33
    ldr	r0, =CARD_SINISTER_SERPENT
    cmp	r1, r0
    beq	.L_skip_35
    b	.L_skip_34
    .ltorg
.L_skip_33:
    ldr	r0, =CARD_RETURN_ZOMBIE
    cmp	r1, r0
    bne	.L_skip_34
    lsr	r0, r4, #31
    add	r1, r0, #0
    mul	r1, r7
    add	r1, r1, r6
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    bne	.L_skip_34
    lsr	r0, r4, #31
    mul	r0, r7
    add	r0, r0, r6
    ldr	r1, [r0, #0]
    ldr	r0, =0x000001F3
    cmp	r1, r0
    bls	.L_skip_34
    movs	r1, #1
    mov	ip, r1
.L_skip_34:
    mov	r2, ip
    cmp	r2, #0
    beq	.L_skip_36
.L_skip_35:
    ldr	r0, =EffectContext_order_locations
    add	r0, sl
    mov	r1, r8
    ldrb	r1, [r1, #0]
    add	r0, r1, r0
    strb	r3, [r0, #0]
    mov	r2, r8
    ldrb	r0, [r2, #0]
    add	r0, #1
    strb	r0, [r2, #0]
.L_skip_36:
    add	r5, #1
    ldr	r1, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    mov	r3, r9
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r0, r9
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop_4
.L_skip_37:
    movs	r5, #0
    ldr	r7, =Duelist
    movs	r3, #1
    mov	r8, r3
    ldr	r0, =EffectContext + EffectContext_order_locations
    mov	r9, r0
    mov	r6, r9
    add	r6, #128
.L_loop_5:
    ldr	r1, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r0, r7, r1
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #30
    lsr	r0, r3, #31
    mov	r2, r8
    sub	r0, r2, r0
    movs	r1, #11
    mul	r0, r1
    add	r0, r5, r0
    ldr	r2, =TargetSelect - Duelist
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_38
    movs	r1, #127
    and	r1, r4
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_38
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_38
    lsr	r0, r3, #31
    mov	r3, r8
    sub	r0, r3, r0
    add	r1, r4, #0
    bl	CanActivateInStandbyPhase
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_38
    ldrb	r0, [r6, #0]
    add	r0, r9
    strb	r4, [r0, #0]
    ldrb	r0, [r6, #0]
    add	r0, #1
    strb	r0, [r6, #0]
.L_skip_38:
    add	r5, #1
    cmp	r5, #10
    ble	.L_loop_5
    ldr	r2, =EffectContext
    ldr	r5, =EffectContext_order_count
    add	r1, r2, r5
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_39
    ldr	r4, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_duel_music_enabled
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    movs	r1, #2
    movs	r2, #0
    bl	TriggerCardEffectEvent
    ldr	r2, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r4, r4, r2
    ldr	r0, [r4, #0]
    ldr	r1, =~TargetSelect_phase_state_MASK
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #11
    orr	r0, r1
    str	r0, [r4, #0]
    b	.L_F_08065342
    .ltorg
.L_skip_39:
    movs	r5, #0
    ldrb	r3, [r1, #0]
    cmp	r5, r3
    bge	.L_skip_45
    ldr	r0, =EffectContext_order_locations
    add	r0, r0, r2
    mov	sl, r0
    ldr	r2, =Duelist
    mov	r8, r2
    movs	r7, #127
    movs	r4, #128
    mov	r9, r1
    movs	r6, #1
.L_loop_6:
    mov	r3, sl
    add	r0, r5, r3
    ldrb	r3, [r0, #0]
    add	r0, r3, #0
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r3, #0
    and	r0, r4
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldr	r0, [r1, #48]
    lsl	r1, r0, #12
    lsr	r0, r1, #24
    add	r2, r7, #0
    and	r2, r0
    cmp	r2, #5
    beq	.L_skip_43
    cmp	r2, #5
    bgt	.L_skip_40
    cmp	r2, #0
    beq	.L_skip_41
    b	.L_skip_44
    .ltorg
.L_skip_40:
    cmp	r2, #10
    beq	.L_skip_43
    cmp	r2, #13
    bne	.L_skip_44
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    and	r0, r6
    lsl	r0, r0, #31
    movs	r1, #144
    lsl	r1, r1, #19
    b	.L_skip_42
.L_skip_41:
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    and	r0, r6
    lsl	r0, r0, #31
    movs	r1, #140
    lsl	r1, r1, #19
.L_skip_42:
    orr	r3, r1
    orr	r0, r3
    movs	r1, #0
    bl	TriggerCardEffectEventAtLocation
    b	.L_skip_44
.L_skip_43:
    add	r0, r3, #0
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r3, #0
    and	r0, r4
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r8
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    and	r0, r6
    lsl	r0, r0, #31
    movs	r1, #152
    lsl	r1, r1, #19
    orr	r3, r1
    orr	r0, r3
    movs	r1, #0
    bl	TriggerCardEffectEventAtLocation
.L_skip_44:
    add	r5, #1
    mov	r0, r9
    ldrb	r0, [r0, #0]
    cmp	r5, r0
    blt	.L_loop_6
.L_skip_45:
    ldr	r2, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r2, r1
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_state_MASK
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #11
    b	.L_skip_55
    .ltorg
.L_skip_46:
    lsr	r0, r0, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #15
    ldr	r1, =~TargetSelect_phase_state_MASK
    and	r1, r3
    orr	r1, r0
    str	r1, [r5, #0]
    b	.L_F_08065342
    .ltorg
.L_skip_47:
    movs	r0, #6
    movs	r1, #0
    bl	StartEffectCardList
    movs	r5, #0
    ldr	r1, =EffectContext
    ldr	r2, =EffectContext_order_count
    add	r0, r1, r2
    ldrb	r3, [r0, #0]
    cmp	r5, r3
    bge	.L_skip_48
    add	r6, r0, #0
    ldr	r0, =EffectContext_order_locations
    add	r4, r1, r0
.L_loop_7:
    add	r0, r5, r4
    ldrb	r0, [r0, #0]
    bl	AddLocationToCardList
    add	r5, #1
    ldrb	r1, [r6, #0]
    cmp	r5, r1
    blt	.L_loop_7
.L_skip_48:
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_order_count
    add	r0, r0, r2
    ldrb	r1, [r0, #0]
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    add	r2, r4, #0
    movs	r3, #7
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
    ldrb	r5, [r4, #0]
    and	r0, r5
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =Duelist
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r2, r3
    ldr	r3, [r2, #0]
    lsl	r1, r3, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =~TargetSelect_phase_state_MASK
    and	r0, r3
    b	.L_skip_55
    .ltorg
.L_skip_49:
    movs	r5, #0
    ldr	r0, =EffectContext
    ldr	r2, =EffectContext_order_count
    add	r1, r0, r2
    ldrb	r3, [r1, #0]
    cmp	r5, r3
    bge	.L_skip_50
    sub	r2, #128
    add	r4, r0, r2
    add	r3, r1, #0
    ldr	r2, =DuelState
.L_loop_8:
    add	r1, r5, r4
    ldr	r0, [r2, #36]
    lsr	r0, r0, #11
    strb	r0, [r1, #0]
    add	r2, #4
    add	r5, #1
    ldrb	r0, [r3, #0]
    cmp	r5, r0
    blt	.L_loop_8
.L_skip_50:
    ldr	r1, =Duelist
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r1, r3
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_state_MASK
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #9
    b	.L_skip_55
    .ltorg
.L_skip_51:
    ldr	r0, =TargetSelect - Duelist + TargetSelect_phase_frames + 0x1
    add	r1, r4, r0
    movs	r0, #127
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unused_28_7
    add	r1, r4, r3
    movs	r0, #128
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    sub	r3, #2
    add	r1, r4, r3
    ldr	r0, =~TargetSelect_phase_frames_MASK
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r2, [r5, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =~TargetSelect_phase_state_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r5, #0]
.L_skip_52:
    ldr	r4, =Duelist
    ldr	r3, =TargetSelect - Duelist + TargetSelect_phase_frames
    add	r6, r4, r3
    ldrh	r3, [r6, #0]
    lsl	r2, r3, #17
    ldr	r5, =EffectContext
    ldr	r0, =EffectContext_order_count
    add	r1, r5, r0
    lsr	r0, r2, #24
    ldrb	r1, [r1, #0]
    cmp	r0, r1
    bcs	.L_skip_54
    ldr	r2, =EffectContext_order_locations
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	RunUpkeepCost
    cmp	r0, #0
    bne	.L_skip_53
    bl	.L_F_08065342
.L_skip_53:
    ldr	r3, =TargetSelect - Duelist + TargetSelect_phase_frames + 0x1
    add	r1, r4, r3
    movs	r0, #127
    ldrb	r5, [r1, #0]
    and	r0, r5
    strb	r0, [r1, #0]
    ldr	r0, =TargetSelect - Duelist + TargetSelect_unused_28_7
    add	r1, r4, r0
    movs	r0, #128
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, =~TargetSelect_phase_frames_MASK
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #0]
    bl	.L_F_08065342
    .ltorg
.L_skip_54:
    ldr	r0, =~TargetSelect_phase_frames_MASK
    and	r0, r3
    strh	r0, [r6, #0]
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unused_24_0
    add	r2, r4, r3
    ldr	r0, [r2, #0]
    ldr	r1, =~TargetSelect_phase_state_MASK
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #9
.L_skip_55:
    orr	r0, r1
    str	r0, [r2, #0]
    bl	.L_F_08065342
    .ltorg
.L_F_08065BDC:
    ldr	r0, =str_skip_the_standby_phase
    bl	AskQuestion
.L_F_08065BE2:
    movs	r0, #1
.L_F_08065BE4:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
