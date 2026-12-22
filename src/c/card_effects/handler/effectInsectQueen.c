#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 EffectInsectQueen(struct CardEffectArgs *args) {
    s32 action;
    if (EffectContext.handler_step == EFFECT_HANDLER_STEP_START) {
        if ((u16)TestCardFlagAt(args->location, 14)) {
            if (args->player) {
                action = ACTION_PLAYER_1 | 60;
            } else {
                action = 60;
            }
            QueueActionParams(action, args->location, 14);
            F_0806CA2C(args->player, args->player, 1, 0);
            return 100;
        }
    }
    return 0;
}
