#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 EffectCut5530(struct CardEffectArgs *args) {
    if (CARD_EFFECT_ARGS_NEGATED(args) || EffectContext.handler_step != EFFECT_HANDLER_STEP_START) {
        return 0;
    } else {
        SetTargetSelectRequest(OPPONENT(args->player), 9, 0, 0);
        return EFFECT_HANDLER_STEP_127;
    }
}
