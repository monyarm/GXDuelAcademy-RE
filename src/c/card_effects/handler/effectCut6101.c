#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectCut6101(struct CardEffectArgs *args, u32 target)
{
    if (args->origin == ORIGIN_MONSTER && args->event == STANDBY_PHASE) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (ConditionGraveyardHasMonster(args, target) && args->target_count == 1) {
                    switch
                        PLACE_ZONE(LOCATION_CARD(args->targets[0]).zone) {
                            case ZONE_DECK:
                            case ZONE_HAND:
                                RecordSpecialSummonAskPosition(args->player, args->targets[0], 1, 0);
                                return EFFECT_HANDLER_STEP_127;
                        }
                }
                break;
            case EFFECT_HANDLER_STEP_127:
                QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_CARD_FLAG), args->targets[0],
                                  CARD_FLAG_ONCE_PER_TURN_EFFECT);
                return EFFECT_HANDLER_STEP_10;
        }
    } else {
        DrawCards(args->player, 1);
    }
    return 0;
}
