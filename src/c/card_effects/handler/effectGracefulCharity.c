#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectGracefulCharity(struct CardEffectArgs *args, u32 target)
{
    if (!args->negated) {
        if (EffectContext.handler_step != EFFECT_HANDLER_STEP_127) {
            if (EffectContext.handler_step == EFFECT_HANDLER_STEP_START) {
                if (ConditionCanDraw(args, target)) {
                    DrawCards(args->player, 3);
                    return EFFECT_HANDLER_STEP_127;
                }
            }
        } else {
            RequestDiscard(args->player, 2, 0, 0);
            return EFFECT_HANDLER_STEP_126;
        }
    }
    return 0;
}
