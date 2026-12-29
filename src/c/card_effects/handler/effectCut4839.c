#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectCut4839(struct CardEffectArgs *args)
{
    s32 i;
    if (!args->negated && args->target_count == 3) {
        for (i = 0; i < args->target_count; i++) {
            if (!GetMonsterCardNumber(args->targets[i], 0)) return EFFECT_HANDLER_STEP_DONE;
        }
        for (i = 0; i < args->target_count; i++) {
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
