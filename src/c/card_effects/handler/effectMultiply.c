#include "global.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "tokens.h"

enum EffectHandlerStep EffectMultiply(struct CardEffectArgs *args, u32 target)
{
    if (!args->negated && ConditionCanActivate(args, target)) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                EffectContext.handler_counter = CountEmptyFieldSlots(args->player);
                EffectContext.handler_step--;
            case EFFECT_HANDLER_STEP_127:
                SUMMON_NEXT_TOKEN(SummonTokenInPosition(args->player, args->player, TOKEN_KURIBOH, 1));
                break;
            case EFFECT_HANDLER_STEP_126:
                if (EffectContext.handler_counter) return EFFECT_HANDLER_STEP_127;
                break;
            next:
                EffectContext.handler_counter--;
                return EFFECT_HANDLER_STEP_126;
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
