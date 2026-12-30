#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/TargetSelect.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectCut5530(struct CardEffectArgs *args)
{
    if (args->negated || EffectContext.handler_step != EFFECT_HANDLER_STEP_START) {
        return 0;
    } else {
        SetTargetSelectRequest(OPPONENT(args->player), REQUEST_LEVEL, 0, 0);
        return EFFECT_HANDLER_STEP_127;
    }
}
