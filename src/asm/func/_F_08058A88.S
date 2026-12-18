.file "_F_08058A88.S"
.thumb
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
    bls	.L_skip
    b	.L_case_19
.L_skip:
    lsl	r0, r0, #2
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
.L_case:
    ldr	r1, =str_it_s_the_draw_phase
    b	.L_skip_2
    .ltorg
.L_case_2:
    ldr	r1, =str_it_s_the_standby_phase
    b	.L_skip_2
    .ltorg
.L_case_3:
    ldr	r1, =str_your_opponent_is_ending_the_main_phase
    b	.L_skip_2
    .ltorg
.L_case_4:
    ldr	r1, =str_your_opponent_is_ending_the_battle_phase
    b	.L_skip_2
    .ltorg
.L_case_5:
    ldr	r1, =str_it_s_the_end_phase
    b	.L_skip_2
    .ltorg
.L_case_6:
    ldr	r7, =PlayerDuelData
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
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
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
    beq	.L_skip_3
    cmp	r3, #1
    beq	.L_skip_4
    b	.L_case_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r1, =str_you_summoned_a_monster
    b	.L_skip_2
    .ltorg
.L_skip_4:
    ldr	r1, =str_your_opponent_summoned_a_monster
    b	.L_skip_2
    .ltorg
.L_case_7:
    ldr	r7, =PlayerDuelData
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
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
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
    beq	.L_skip_5
    cmp	r3, #1
    beq	.L_skip_6
    b	.L_case_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r1, =str_you_flip_summoned_a_monster
    b	.L_skip_2
    .ltorg
.L_skip_6:
    ldr	r1, =str_your_opponent_flip_summoned_a_monster
    b	.L_skip_2
    .ltorg
.L_case_8:
    ldr	r7, =PlayerDuelData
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
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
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
    beq	.L_skip_7
    cmp	r3, #1
    beq	.L_skip_8
    b	.L_case_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r1, =str_you_special_summoned_a_monster
    b	.L_skip_2
    .ltorg
.L_skip_8:
    ldr	r1, =str_your_opponent_special_summoned_a_monster
    b	.L_skip_2
    .ltorg
.L_case_9:
    ldr	r7, =PlayerDuelData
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
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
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
    beq	.L_skip_9
    cmp	r3, #1
    beq	.L_skip_10
    b	.L_case_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r1, =str_you_he_set_a_monster
    b	.L_skip_2
    .ltorg
.L_skip_10:
    ldr	r1, =str_your_opponent_set_a_monster
    b	.L_skip_2
    .ltorg
.L_case_10:
    ldr	r1, =str_spell_or_trap_card_has_been_set
    b	.L_skip_2
    .ltorg
.L_case_11:
    ldr	r1, =str_monster_has_switched_position
    b	.L_skip_2
    .ltorg
.L_case_12:
    ldr	r1, =str_card_on_the_field_has_been_destroyed
    b	.L_skip_2
    .ltorg
.L_case_13:
    ldr	r1, =str_a_monster_was_destroyed_in_battle
    b	.L_skip_2
    .ltorg
.L_case_14:
    ldr	r1, =str_card_was_sent_to_the_graveyard
    b	.L_skip_2
    .ltorg
.L_case_15:
    ldr	r1, =str_the_equip_card_has_equipped_on_the_monst
    b	.L_skip_2
    .ltorg
.L_case_16:
    ldr	r7, =PlayerDuelData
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
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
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
    beq	.L_skip_11
    cmp	r3, #1
    beq	.L_skip_12
    b	.L_case_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r1, =str_you_declared_an_attack
    b	.L_skip_2
    .ltorg
.L_skip_12:
    ldr	r1, =str_your_opponent_declared_an_attack
    b	.L_skip_2
    .ltorg
.L_case_17:
    movs	r0, #0
    strh	r0, [r5, #0]
    ldrh	r2, [r6, #6]
    cmp	r2, #255
    bne	.L_skip_13
    ldr	r1, =str_it_s_the_damage_step
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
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
    bge	.L_case_19
    ldrh	r0, [r6, #6]
    bl	GetCardName
    add	r2, r0, #0
    add	r0, r5, #0
    ldr	r1, =str_the_target_of_attack_is_5_s_7_6_d_7_atk
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    add	r1, r5, #0
    add	r2, r4, #0
    bl	F_080E1FF0
    add	r0, r5, #0
    mov	r1, sp
    add	r2, r7, #0
    bl	F_080E1FF0
    b	.L_case_19
    .ltorg
.L_case_18:
    ldr	r1, =str_start_to_calculate_battle_damage
    b	.L_skip_2
    .ltorg
.L_case_20:
    ldr	r1, =str_you_received_battle_damage
.L_skip_2:
    add	r0, r5, #0
    bl	F_080E1E08
    b	.L_case_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_21:
    ldr	r1, =str_you_received_damage
    add	r0, r5, #0
    bl	F_080E1E08
.L_case_19:
    add	r0, r5, #0
    bl	StringLength
    cmp	r0, #0
    ble	.L_skip_14
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    beq	.L_skip_15
    ldr	r1, =table_17D621C + 0x18C
    add	r0, r5, #0
    bl	F_080E1E20
.L_skip_15:
    ldr	r1, =str_activate_the_effect_of_spell_trap_effect
    add	r0, r5, #0
    bl	F_080E1E20
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    ldr	r1, =str_activate_the_effect_of_spell_trap_effect
    add	r0, r5, #0
    bl	F_080E1E08
.L_skip_16:
    add	sp, #128
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
