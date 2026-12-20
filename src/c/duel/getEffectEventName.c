#include "global.h"

extern u32 str_damage_step_before_damage_calculation;

extern u32 str_draw_phase;

extern u32 str_during_the_damage_step;

extern u32 str_end_phase;

extern u32 str_standby_phase;

extern u32 str_when_attack_is_declared;

extern u32 str_when_battle_damage_occurs;

extern u32 str_when_card_is_sent_to_the_graveyard;

extern u32 str_when_card_on_the_field_is_destroyed;

extern u32 str_when_damage_occurs;

extern u32 str_when_equip_card_is_equipped;

extern u32 str_when_monster_is_destroyed_in_battle;

extern u32 str_when_monster_is_set;

extern u32 str_when_monster_is_successfully_flip_summon;

extern u32 str_when_monster_is_successfully_special_sum;

extern u32 str_when_monster_is_successfully_summoned;

extern u32 str_when_position_of_monster_changes;

extern u32 str_when_spell_trap_card_is_set;

extern u32 str_when_the_battle_phase_ends;

extern u32 str_when_the_main_phase_ends;

inline int inline_fn(int arg0) {
    return arg0;
}

s32 GetEffectEventName(u32 event) {
    switch (inline_fn(event - 1)) {
        case 0:
            return &str_draw_phase;

        case 1:
            return &str_standby_phase;

        case 2:
            return &str_when_the_main_phase_ends;

        case 3:
            return &str_when_the_battle_phase_ends;

        case 4:
            return &str_end_phase;

        case 5:
            return &str_when_monster_is_successfully_summoned;

        case 6:
            return &str_when_monster_is_successfully_flip_summon;

        case 7:
            return &str_when_monster_is_successfully_special_sum;

        case 8:
            return &str_when_monster_is_set;

        case 9:
            return &str_when_spell_trap_card_is_set;

        case 10:
            return &str_when_position_of_monster_changes;

        case 11:
            return &str_when_card_on_the_field_is_destroyed;

        case 12:
            return &str_when_monster_is_destroyed_in_battle;

        case 13:
            return &str_when_card_is_sent_to_the_graveyard;

        case 14:
            return &str_when_equip_card_is_equipped;

        case 15:
            return &str_when_attack_is_declared;

        case 16:
            return &str_damage_step_before_damage_calculation;

        case 18:
            return &str_during_the_damage_step;

        case 19:
            return &str_when_battle_damage_occurs;

        case 20:
            return &str_when_damage_occurs;

        case 17:
            return 0;

        default:
            return 0;
    }
}
