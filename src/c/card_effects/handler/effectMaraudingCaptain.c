#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 EffectMaraudingCaptain(struct CardEffectArgs *args, u32 a1) {
    if (EffectContext.handler_step == EFFECT_HANDLER_STEP_START) {
        if (ConditionOnSummon(args, a1) != 0 && CARD_EFFECT_ARGS_TARGET_COUNT(args) == 1) {
            if (F_0802B02C(args, args->target) != 0) {
                RecordMonsterSet(args->player, args->target, 1, 4);
                return EFFECT_HANDLER_STEP_127;
            }
        }
    }
    return 0;
}
