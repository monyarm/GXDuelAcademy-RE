#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectMaraudingCaptain(struct CardEffectArgs *args, u32 target)
{
    if (EffectContext.handler_step == EFFECT_HANDLER_STEP_START) {
        if (ConditionOnSummon(args, target) && args->target_count == 1) {
            if (CanSpecialSummonLowLevelFromHand(args, args->targets[0]) != 0) {
                RecordSpecialSummonAskPosition(args->player, args->targets[0], 1, 4);
                return EFFECT_HANDLER_STEP_127;
            }
        }
    }
    return 0;
}
