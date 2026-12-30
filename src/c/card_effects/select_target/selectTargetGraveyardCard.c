#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/ActionQueue.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 CountEffectCandidates(u32 player, enum CardId card, u32 list);
s32 PickListCardForAi(u32 card, u32 list);
void AddEffectTarget(struct CardEffectArgs *args, u32 location);
void FusionSummonDialogue(u32 player, u32 kind, enum CardId card, u32 source);
void ReplaceNumberInTemplate(char *out, const char *text, s32 number);
void ReplaceStringInTemplate2(char *out, const char *template, const char *text);

s32 SelectTargetGraveyardCard(struct CardEffectArgs *args) {
    char text[128];

    if (args->player) {
        args->target_count = 0;
        if (PickListCardForAi(LOCATION_CARD(args->location).card, 0)) {
            QueueActionParam(ACTION_SHOW_CARD, DuelState.chosen[0].location);
            AddEffectTarget(args, DuelState.chosen[0].location);
        }
        return 1;
    }
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            if (!CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                       0))
                return 1;
            if (args->player) {
                if (!PickListCardForAi(LOCATION_CARD(args->location).card, 0)) return 1;
                EffectContext.select_target_step = 2;
                return 0;
            }
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_MASK_OF_DARKNESS:
                    AskQuestion(str_select_trap_card_in_the_list_to_add_to_y);
                    break;
                case CARD_MAGICIAN_OF_FAITH:
                case CARD_SPELL_REPRODUCTION:
                    AskQuestion(str_select_spell_card_in_the_list_to_add_to);
                    break;
                case CARD_ELEGANT_EGOTIST:
                case CARD_GRAVEKEEPERS_SPY:
                case CARD_DARK_FLARE_KNIGHT:
                case CARD_KNIGHTS_TITLE:
                case CARD_SAGES_STONE:
                case CARD_DIMENSION_DISTORTION:
                case CARD_DEDICATION_THROUGH_LIGHT_AND_DARKNESS:
                case CARD_SPIRIT_CALLER:
                case CARD_ORD_6101:
                case CARD_RELEASE_RESTRAINT:
                case CARD_HERO_SIGNAL:
                case CARD_D_D_M_DIFFERENT_DIMENSION_MASTER:
                    AskQuestion(str_select_monster_in_the_list_to_special_su_3);
                    break;
                case CARD_CHIMERA_THE_FLYING_MYTHICAL_BEAST:
                case CARD_MONSTER_REBORN:
                case CARD_PREMATURE_BURIAL:
                case CARD_CALL_OF_THE_HAUNTED:
                case CARD_AUTONOMOUS_ACTION_UNIT:
                case CARD_MIRACLE_RESTORING:
                case CARD_SOUL_RESURRECTION:
                case CARD_THE_CREATOR:
                case CARD_FULFILLMENT_OF_THE_CONTRACT:
                case CARD_RE_FUSION:
                case CARD_SPIRITUAL_EARTH_ART_KUROGANE:
                    AskQuestion(str_select_monster_in_the_list_to_special_su);
                    break;
                case CARD_DES_FERAL_IMP:
                case CARD_A_FEATHER_OF_THE_PHOENIX:
                    AskQuestion(str_select_card_to_add_to_the_deck);
                    break;
                case CARD_MONSTER_REINCARNATION:
                    ReplaceNumberInTemplate(text, str_select_6_d_7_cards_in_the_list_to_add_to, 1);
                    AskQuestion(text);
                    break;
                case CARD_WITCH_DOCTOR_OF_CHAOS:
                    AskQuestion(str_select_card_in_the_list_to_remove_from_t);
                    break;
                case CARD_ULTRA_EVOLUTION_PILL:
                    ReplaceStringInTemplate2(text, str_select_5_s_7_monster_to_special_summon_f,
                                             type_name_dinosaur);
                    AskQuestion(text);
                    break;
                case CARD_HIDDEN_SOLDIER:
                    ReplaceStringInTemplate2(text, str_select_5_s_7_monster_to_special_summon_f,
                                             attr_name_dark);
                    AskQuestion(text);
                    break;
                default:
                    AskQuestion(str_select_target_card_from_list);
                    break;
            }
            EffectContext.select_target_step++;
            return 0;
        case 1:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            EffectContext.select_target_step++;
            return 0;
        case 2:
            QueueActionParam(ACTION_SHOW_CARD, DuelState.chosen[0].location);
            EffectContext.select_target_step++;
            return 0;
        default:
            AddEffectTarget(args, DuelState.chosen[0].location);
            return 1;
    }
    return 0;
}
