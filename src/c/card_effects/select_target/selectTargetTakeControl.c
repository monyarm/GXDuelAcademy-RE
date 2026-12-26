#include "global.h"
#include "structs/DuelProgress.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "duels.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

s32 SelectTargetTakeControl(struct CardEffectArgs *args) {
    u32 zones;
    if (args->origin == ORIGIN_FACE_UP && args->event == 2) return 1;
    if (args->player) {
        s32 location = PickMonsterToDestroyForAi(args, 1, -1);
        args->target_count = 0;
        if (location != LOCATION_NONE) SelectEffectTarget(args, location);
        return 1;
    }
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_ORD_4647:
                    if (!CountMonstersInState(OPPONENT(args->player), 0, 0)) return 1;
                    AskQuestion(str_select_1_opponents_monster_to_switch_co);
                    break;
                case CARD_CHANGE_OF_HEART:
                case CARD_ORD_5035:
                case CARD_RESHEF_THE_DARK_BEING:
                    if (!CountMonstersInState(OPPONENT(args->player), 0, 0)) return 1;
                    AskQuestion(str_select_and_gain_control_of_1_opponents_2);
                    break;
                case CARD_SNATCH_STEAL:
                case CARD_ORD_5222:
                    if (!CountMonstersInState(OPPONENT(args->player), 1, 0)) return 1;
                    AskQuestion(str_select_and_gain_control_of_1_opponents);
                    break;
                default:
                    if (!CountMonstersInState(OPPONENT(args->player), 0, 0)) return 1;
                    AskQuestion(str_select_opponents_monster_as_a_target);
                    break;
            }
            EffectContext.select_target_step++;
            return 0;
        default:
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_ORD_4647:
                case CARD_CHANGE_OF_HEART:
                case CARD_ORD_5035:
                case CARD_RESHEF_THE_DARK_BEING:
                    zones = PICK_OPPONENT(PICK_MONSTER);
                    break;
                case CARD_SHADOW_SPELL:
                case CARD_SNATCH_STEAL:
                case CARD_ORD_5222:
                    zones = PICK_OPPONENT(PICK_FACE_UP_MONSTER);
                    break;
            }
            if (PickFieldLocation(zones)) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (DuelProgress.demo && SysState.duel == CYBER_END_DUEL && location != LOCATION(1, 3)) {
                    PlaySfx(SOUND_ERROR);
                    return 0;
                }
                if (CallCanTarget(args, location) && SelectEffectTarget(args, location)) return 1;
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
