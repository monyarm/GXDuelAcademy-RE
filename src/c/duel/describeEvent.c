#include "global.h"
#include "strings/duel_assertion_strings.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/SaveData.h"
#include "game/gfx.h"

const char *GetCardName(u32 location);
void ReplaceStringInTemplate2(char *out, const char *template, const char *text);
void ReplaceNumberInTemplate(char *out, const char *template, u32 number);
void StrCopy(char *out, const char *text);
void StrCat(char *out, const char *text);
s32 StringLength(const char *text);

/* two texts for what happened to a monster: of the player, and of the opponent */
#define SAY_WHOSE_MONSTER(own, opponents)                              \
    switch (LOCATION_PLAYER(LOCATION_CARD(event->event_value).zone)) { \
        case 0:                                                        \
            StrCopy(text, own);                                        \
            break;                                                     \
        case 1:                                                        \
            StrCopy(text, opponents);                                  \
            break;                                                     \
    }

/* what happened, and whether the player activates something now */
void DescribeEvent(struct CardEffectArgs *event, char *text) {
    char part[128];

    *(u16 *)text = 0;
    switch (event->event) {
        case DRAW_PHASE:
            StrCopy(text, str_its_the_draw_phase);
            break;
        case STANDBY_PHASE:
            StrCopy(text, str_its_the_standby_phase);
            break;
        case MAIN_PHASE_END:
            StrCopy(text, str_your_opponent_is_ending_the_main_phase);
            break;
        case BATTLE_PHASE_END:
            StrCopy(text, str_your_opponent_is_ending_the_battle_phase);
            break;
        case END_PHASE:
            StrCopy(text, str_its_the_end_phase);
            break;
        case CARD_EFFECT_EVENT_SUMMONED:
            SAY_WHOSE_MONSTER(str_you_summoned_a_monster, str_your_opponent_summoned_a_monster);
            break;
        case CARD_EFFECT_EVENT_FLIP_SUMMONED:
            SAY_WHOSE_MONSTER(str_you_flip_summoned_a_monster, str_your_opponent_flip_summoned_a_monster);
            break;
        case CARD_EFFECT_EVENT_SPECIAL_SUMMONED:
            SAY_WHOSE_MONSTER(str_you_special_summoned_a_monster,
                              str_your_opponent_special_summoned_a_monster);
            break;
        case CARD_EFFECT_EVENT_MONSTER_SET:
            SAY_WHOSE_MONSTER(str_you_he_set_a_monster, str_your_opponent_set_a_monster);
            break;
        case CARD_EFFECT_EVENT_SPELL_TRAP_SET:
            StrCopy(text, str_spell_or_trap_card_has_been_set);
            break;
        case CARD_EFFECT_EVENT_POSITION_CHANGED:
            StrCopy(text, str_monster_has_switched_position);
            break;
        case CARD_EFFECT_EVENT_DESTROYED:
            StrCopy(text, str_card_on_the_field_has_been_destroyed);
            break;
        case CARD_EFFECT_EVENT_DESTROYED_IN_BATTLE:
            StrCopy(text, str_a_monster_was_destroyed_in_battle);
            break;
        case CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD:
            StrCopy(text, str_card_was_sent_to_the_graveyard);
            break;
        case CARD_EFFECT_EVENT_EQUIPPED:
            StrCopy(text, str_the_equip_card_has_equipped_on_the_monst);
            break;
        case CARD_EFFECT_EVENT_ATTACK_DECLARED:
            SAY_WHOSE_MONSTER(str_you_declared_an_attack, str_your_opponent_declared_an_attack);
            break;
        case CARD_EFFECT_EVENT_BEFORE_DAMAGE_CALCULATION:
            *(u16 *)text = 0;
            if (event->event_value_2 == LOCATION_NONE) {
                StrCopy(text, str_its_the_damage_step);
            } else {
                u16 atk = LOCATION_CARD(event->event_value_2).atk;
                u16 def = LOCATION_CARD(event->event_value_2).def;

                if (LOCATION_CARD(event->event_value_2).face_up) {
                    ReplaceStringInTemplate2(text, str_the_target_of_attack_is_5_s_7_6_d_7_atk,
                                             GetCardName(event->event_value_2));
                    ReplaceNumberInTemplate(part, text, atk);
                    ReplaceNumberInTemplate(text, part, def);
                }
            }
            break;
        case CARD_EFFECT_EVENT_18:
            StrCopy(text, str_start_to_calculate_battle_damage);
            break;
        case CARD_EFFECT_EVENT_BATTLE_DAMAGE:
            StrCopy(text, str_you_received_battle_damage);
            break;
        case CARD_EFFECT_EVENT_DAMAGE:
            StrCopy(text, str_you_received_damage);
            break;
    }
    if (StringLength(text) > 0) {
        if (!(REGION_JP ? SAVE_LANGUAGE == 0 : IS_JAPANESE_ROM())) StrCat(text, str_space);
        StrCat(text, str_activate_the_effect_of_spell_trap_effect);
    } else {
        StrCopy(text, str_activate_the_effect_of_spell_trap_effect);
    }
}
