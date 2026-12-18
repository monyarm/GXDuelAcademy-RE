.file "_F_0800BD0C.S"
.thumb
F_0800BD0C:
    sub	r0, #1
    cmp	r0, #20
    bls	.L_skip
    b	.L_case_18
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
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
    ldr	r0, =str_draw_phase
    b	.L_return
    .ltorg
.L_case_2:
    ldr	r0, =str_standby_phase
    b	.L_return
    .ltorg
.L_case_3:
    ldr	r0, =str_when_the_main_phase_ends
    b	.L_return
    .ltorg
.L_case_4:
    ldr	r0, =str_when_the_battle_phase_ends
    b	.L_return
    .ltorg
.L_case_5:
    ldr	r0, =str_end_phase
    b	.L_return
    .ltorg
.L_case_6:
    ldr	r0, =str_when_monster_is_successfully_summoned
    b	.L_return
    .ltorg
.L_case_7:
    ldr	r0, =str_when_monster_is_successfully_flip_summon
    b	.L_return
    .ltorg
.L_case_8:
    ldr	r0, =str_when_monster_is_successfully_special_sum
    b	.L_return
    .ltorg
.L_case_9:
    ldr	r0, =str_when_monster_is_set
    b	.L_return
    .ltorg
.L_case_10:
    ldr	r0, =str_when_spell_trap_card_is_set
    b	.L_return
    .ltorg
.L_case_11:
    ldr	r0, =str_when_position_of_monster_changes
    b	.L_return
    .ltorg
.L_case_12:
    ldr	r0, =str_when_card_on_the_field_is_destroyed
    b	.L_return
    .ltorg
.L_case_13:
    ldr	r0, =str_when_monster_is_destroyed_in_battle
    b	.L_return
    .ltorg
.L_case_14:
    ldr	r0, =str_when_card_is_sent_to_the_graveyard
    b	.L_return
    .ltorg
.L_case_15:
    ldr	r0, =str_when_equip_card_is_equipped
    b	.L_return
    .ltorg
.L_case_16:
    ldr	r0, =str_when_attack_is_declared
    b	.L_return
    .ltorg
.L_case_17:
    ldr	r0, =str_damage_step_before_damage_calculation
    b	.L_return
    .ltorg
.L_case_19:
    ldr	r0, =str_during_the_damage_step
    b	.L_return
    .ltorg
.L_case_20:
    ldr	r0, =str_when_battle_damage_occurs
    b	.L_return
    .ltorg
.L_case_21:
    ldr	r0, =str_when_damage_occurs
    b	.L_return
    .ltorg
.L_case_18:
    movs	r0, #0
.L_return:
    bx	lr
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
