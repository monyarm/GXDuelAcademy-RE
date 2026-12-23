#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 EffectDiscardOnBattleDamage(struct CardEffectArgs *args) {
    s32 v0;
    if (EffectContext.handler_step != EFFECT_HANDLER_STEP_START) {
        v0 = 0;
    } else {
        RequestRandomDiscard(OPPONENT(args->player), 1, 1);
        v0 = EFFECT_HANDLER_STEP_10;
    }
    return v0;
}
