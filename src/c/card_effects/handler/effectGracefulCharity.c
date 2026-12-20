#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 EffectGracefulCharity(struct CardEffectArgs *args, u32 a1) {
    if (!CARD_EFFECT_ARGS_NEGATED(args)) {
        if (EffectContext.handler_step != EFFECT_HANDLER_STEP_127) {
            if (EffectContext.handler_step == EFFECT_HANDLER_STEP_START) {
                if (ConditionCanDraw(args, a1) != 0) {
                    DrawCards(args->player, 3);
                    return EFFECT_HANDLER_STEP_127;
                }
            }
        } else {
            F_08026A3C(args->player, 2, 0, 0);
            return EFFECT_HANDLER_STEP_126;
        }
    }
    return 0;
}
