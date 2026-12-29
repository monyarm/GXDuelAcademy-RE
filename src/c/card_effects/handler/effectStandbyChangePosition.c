#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

extern const u16 card_number_to_id[];

enum EffectHandlerStep EffectStandbyChangePosition(struct CardEffectArgs *args)
{
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (args->player) break;
                AskYesOrNoQuestion(str_will_you_change_the_position_of_your_opp);
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_127:
                if (!PromptState.answer) break;
                switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                    case CARD_AQUA_SPIRIT:
                    case CARD_GARUDA_THE_WIND_SPIRIT:
                        AskQuestion(str_select_opponents_face_up_monster_to_cha);
                        return EFFECT_HANDLER_STEP_126;
                    case CARD_INFERNO_HAMMER:
                        AskQuestion(str_select_monster_to_switch_to_face_down_de);
                        return EFFECT_HANDLER_STEP_126;
                }
                break;
            case EFFECT_HANDLER_STEP_126:
                if (PickFieldLocation(PICK_OPPONENT(PICK_FACE_UP_MONSTER))) {
                    u32 location = DUEL_FIELD->select.picked_location;
                    ChangeBattlePosition(OPPONENT(args->player), location, 0, 0);
                    if (card_number_to_id[LOCATION_CARD(args->location).card] == CARD_AQUA_SPIRIT)
                        QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_CARD_FLAG), (u8)location,
                                          CARD_FLAG_POSITION_FIXED);
                    return EFFECT_HANDLER_STEP_125;
                }
                return EFFECT_HANDLER_STEP_126;
        }
    }
    return 0;
}
