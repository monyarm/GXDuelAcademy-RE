#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectTheCreator(struct CardEffectArgs *args, u32 target)
{
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (Duelist[args->player].hand_count) {
                    QueueActionParams(PLAYER_ACTION(args->location, ACTION_CLEAR_CARD_FLAG), args->location,
                                      CARD_FLAG_ONCE_PER_TURN_EFFECT);
                    PromptDiscard(args->player, 1, 0, 0);
                    return EFFECT_HANDLER_STEP_127;
                }
                break;
            case EFFECT_HANDLER_STEP_127:
                if (ConditionCanActivate(args, target) && HasEmptyFieldSlots(args->player) &&
                    args->target_count == 1 &&
                    LOCATION_SLOT(LOCATION_CARD(args->targets[0]).zone) == ZONE_GRAVEYARD) {
                    RecordSpecialSummonAskPosition(args->player, args->targets[0], 1, 16);
                    return EFFECT_HANDLER_STEP_10;
                }
                break;
        }
    }
    return 0;
}
