.file "_F_08058A88.S"
.thumb
.balign 4
F_08058A88:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #128
    add	r6, r0, #0
    add	r5, r1, #0
    movs	r0, #0
    strh	r0, [r5, #0]
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    sub	r0, #1
    cmp	r0, #20
    bls	.L_loc_2
    b	.L_loc_35
.L_loc_2:
    lsl	r0, r0, #2
    ldr	r1, .L_data_1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_data_1:
    .word .L_data_2
.L_data_2:
    .word .L_loc_3
    .word .L_loc_4
    .word .L_loc_5
    .word .L_loc_6
    .word .L_loc_7
    .word .L_loc_8
    .word .L_loc_11
    .word .L_loc_14
    .word .L_loc_17
    .word .L_loc_20
    .word .L_loc_21
    .word .L_loc_22
    .word .L_loc_23
    .word .L_loc_24
    .word .L_loc_25
    .word .L_loc_26
    .word .L_loc_29
    .word .L_loc_31
    .word .L_loc_35
    .word .L_loc_32
    .word .L_loc_34
.L_loc_3:
    ldr	r1, .L_data_3
    b	.L_loc_33
.L_data_3:
    .word str_it_s_the_draw_phase
.L_loc_4:
    ldr	r1, .L_data_4
    b	.L_loc_33
.L_data_4:
    .word str_it_s_the_standby_phase
.L_loc_5:
    ldr	r1, .L_data_5
    b	.L_loc_33
.L_data_5:
    .word str_your_opponent_is_ending_the_main_phase
.L_loc_6:
    ldr	r1, .L_data_6
    b	.L_loc_33
.L_data_6:
    .word str_your_opponent_is_ending_the_battle_phase
.L_loc_7:
    ldr	r1, .L_data_7
    b	.L_loc_33
.L_data_7:
    .word str_it_s_the_end_phase
.L_loc_8:
    ldr	r7, .L_data_8
    ldrh	r2, [r6, #4]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r3, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, .L_data_9
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r7
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    cmp	r3, #0
    beq	.L_loc_9
    cmp	r3, #1
    beq	.L_loc_10
    b	.L_loc_35
    .hword 0x0000
.L_data_8:
    .word Duelist
.L_data_9:
    .word DUELIST_SIZE
.L_loc_9:
    ldr	r1, .L_data_10
    b	.L_loc_33
.L_data_10:
    .word str_you_summoned_a_monster
.L_loc_10:
    ldr	r1, .L_data_11
    b	.L_loc_33
.L_data_11:
    .word str_your_opponent_summoned_a_monster
.L_loc_11:
    ldr	r7, .L_data_12
    ldrh	r2, [r6, #4]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r3, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, .L_data_13
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r7
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    cmp	r3, #0
    beq	.L_loc_12
    cmp	r3, #1
    beq	.L_loc_13
    b	.L_loc_35
    .hword 0x0000
.L_data_12:
    .word Duelist
.L_data_13:
    .word DUELIST_SIZE
.L_loc_12:
    ldr	r1, .L_data_14
    b	.L_loc_33
.L_data_14:
    .word str_you_flip_summoned_a_monster
.L_loc_13:
    ldr	r1, .L_data_15
    b	.L_loc_33
.L_data_15:
    .word str_your_opponent_flip_summoned_a_monster
.L_loc_14:
    ldr	r7, .L_data_16
    ldrh	r2, [r6, #4]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r3, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, .L_data_17
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r7
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    cmp	r3, #0
    beq	.L_loc_15
    cmp	r3, #1
    beq	.L_loc_16
    b	.L_loc_35
    .hword 0x0000
.L_data_16:
    .word Duelist
.L_data_17:
    .word DUELIST_SIZE
.L_loc_15:
    ldr	r1, .L_data_18
    b	.L_loc_33
.L_data_18:
    .word str_you_special_summoned_a_monster
.L_loc_16:
    ldr	r1, .L_data_19
    b	.L_loc_33
.L_data_19:
    .word str_your_opponent_special_summoned_a_monster
.L_loc_17:
    ldr	r7, .L_data_20
    ldrh	r2, [r6, #4]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r3, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, .L_data_21
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r7
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    cmp	r3, #0
    beq	.L_loc_18
    cmp	r3, #1
    beq	.L_loc_19
    b	.L_loc_35
    .hword 0x0000
.L_data_20:
    .word Duelist
.L_data_21:
    .word DUELIST_SIZE
.L_loc_18:
    ldr	r1, .L_data_22
    b	.L_loc_33
.L_data_22:
    .word str_you_he_set_a_monster
.L_loc_19:
    ldr	r1, .L_data_23
    b	.L_loc_33
.L_data_23:
    .word str_your_opponent_set_a_monster
.L_loc_20:
    ldr	r1, .L_data_24
    b	.L_loc_33
.L_data_24:
    .word str_spell_or_trap_card_has_been_set
.L_loc_21:
    ldr	r1, .L_data_25
    b	.L_loc_33
.L_data_25:
    .word str_monster_has_switched_position
.L_loc_22:
    ldr	r1, .L_data_26
    b	.L_loc_33
.L_data_26:
    .word str_card_on_the_field_has_been_destroyed
.L_loc_23:
    ldr	r1, .L_data_27
    b	.L_loc_33
.L_data_27:
    .word str_a_monster_was_destroyed_in_battle
.L_loc_24:
    ldr	r1, .L_data_28
    b	.L_loc_33
.L_data_28:
    .word str_card_was_sent_to_the_graveyard
.L_loc_25:
    ldr	r1, .L_data_29
    b	.L_loc_33
.L_data_29:
    .word str_the_equip_card_has_equipped_on_the_monst
.L_loc_26:
    ldr	r7, .L_data_30
    ldrh	r2, [r6, #4]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r3, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, .L_data_31
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r7
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    cmp	r3, #0
    beq	.L_loc_27
    cmp	r3, #1
    beq	.L_loc_28
    b	.L_loc_35
    .hword 0x0000
.L_data_30:
    .word Duelist
.L_data_31:
    .word DUELIST_SIZE
.L_loc_27:
    ldr	r1, .L_data_32
    b	.L_loc_33
.L_data_32:
    .word str_you_declared_an_attack
.L_loc_28:
    ldr	r1, .L_data_33
    b	.L_loc_33
.L_data_33:
    .word str_your_opponent_declared_an_attack
.L_loc_29:
    movs	r0, #0
    strh	r0, [r5, #0]
    ldrh	r2, [r6, #6]
    cmp	r2, #255
    bne	.L_loc_30
    ldr	r1, .L_data_34
    b	.L_loc_33
    .hword 0x0000   @ pad
.L_data_34:
    .word str_it_s_the_damage_step
.L_loc_30:
    ldr	r3, .L_data_35
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, .L_data_36
    mul	r0, r2
    add	r1, r1, r0
    add	r0, r3, #0
    add	r0, #40
    add	r0, r1, r0
    ldrh	r4, [r0, #0]
    add	r0, r3, #0
    add	r0, #44
    add	r0, r1, r0
    ldrh	r7, [r0, #0]
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_loc_35
    ldrh	r0, [r6, #6]
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r5, #0
    ldr	r1, .L_data_37
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    add	r1, r5, #0
    add	r2, r4, #0
    bl	F_080E1FF0
    add	r0, r5, #0
    mov	r1, sp
    add	r2, r7, #0
    bl	F_080E1FF0
    b	.L_loc_35
.L_data_35:
    .word Duelist
.L_data_36:
    .word DUELIST_SIZE
.L_data_37:
    .word str_the_target_of_attack_is_5_s_7_6_d_7_atk
.L_loc_31:
    ldr	r1, .L_data_38
    b	.L_loc_33
.L_data_38:
    .word str_start_to_calculate_battle_damage
.L_loc_32:
    ldr	r1, .L_data_39
.L_loc_33:
    add	r0, r5, #0
    bl	StrCopy
    b	.L_loc_35
    .hword 0x0000   @ pad
.L_data_39:
    .word str_you_received_battle_damage
.L_loc_34:
    ldr	r1, .L_data_40
    add	r0, r5, #0
    bl	StrCopy
.L_loc_35:
    add	r0, r5, #0
    bl	StringLength
    cmp	r0, #0
    ble	.L_loc_37
    ldr	r1, .L_data_41
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_36
    ldr	r1, .L_data_42
    add	r0, r5, #0
    bl	StrCat
.L_loc_36:
    ldr	r1, .L_data_43
    add	r0, r5, #0
    bl	StrCat
    b	.L_loc_38
.L_data_40:
    .word str_you_received_damage
.L_data_41:
    .word SaveData
.L_data_42:
    .word 0x09801178
.L_data_43:
    .word str_activate_the_effect_of_spell_trap_effect
.L_loc_37:
    ldr	r1, .L_data_44
    add	r0, r5, #0
    bl	StrCopy
.L_loc_38:
    add	sp, #128
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
.L_data_44:
    .word str_activate_the_effect_of_spell_trap_effect
