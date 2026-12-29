#include "global.h"
#include "structs/Duelist.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "tokens.h"

enum EffectHandlerStep EffectInsectQueen(struct CardEffectArgs *args)
{
    enum Action action;
    if (EffectContext.handler_step == EFFECT_HANDLER_STEP_START) {
        if (REGION_JP || (u16)TestCardFlagAt(args->location, CARD_FLAG_ONCE_PER_TURN_EFFECT)) {
            if (args->player) {
                action = ACTION_PLAYER_1 | ACTION_CLEAR_CARD_FLAG;
            } else {
                action = ACTION_CLEAR_CARD_FLAG;
            }
            QueueActionParams(action, args->location, 14);
            SummonTokenInPosition(args->player, args->player, TOKEN_INSECT_MONSTER, 0);
            return EFFECT_HANDLER_STEP_100;
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
