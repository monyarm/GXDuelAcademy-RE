#include "global.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectOrderToCharge(struct CardEffectArgs *args, u32 target)
{
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (!CallCanTarget(args, args->targets[0])) {
                    AskQuestion(str_target_is_incorrect);
                    return EFFECT_HANDLER_STEP_10;
                }
                if (!ConditionOrderToCharge(args, target)) {
                    AskQuestion(str_there_is_no_card_that_can_be_the_target);
                    return EFFECT_HANDLER_STEP_10;
                }
                AskQuestion(str_select_opponents_monster_to_destroy);
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_127:
                if (PickFieldLocation(PICK_OPPONENT(PICK_MONSTER))) {
                    u32 location = DUEL_FIELD->select.picked_location;
                    QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), location);
                    CleanupCardActions();
                    SendCardToGraveyard(args->targets[0],
                                        CARD_MOVE_BY(args->player & 1) | CARD_MOVE_TRIBUTED |
                                            CARD_DESTINATION_GRAVEYARD,
                                        args->location);
                    SendCardToGraveyard(location,
                                        CARD_MOVE_BY(args->player & 1) | CARD_MOVE_DESTROYED |
                                            CARD_DESTINATION_GRAVEYARD,
                                        args->location);
                    ProcessCardActions();
                    break;
                }
                return EFFECT_HANDLER_STEP_127;
        }
    }
    return 0;
}
