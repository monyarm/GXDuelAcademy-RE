#include "global.h"
#include "game/action.h"
#include "game/card.h"
#include "game/effect_list.h"
#include "structs/EffectContext.h"
#include "tokens.h"

enum EffectHandlerStep EffectStrayLambs(struct CardEffectArgs *args, u32 target)
{
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (!ConditionStrayLambs(args, target)) return 0;
                EffectContext.handler_counter = 2;
                EffectContext.handler_step--;
            case EFFECT_HANDLER_STEP_127:
                SUMMON_NEXT_TOKEN(SummonTokenInPosition(args->player, args->player, TOKEN_LAMB, 1));
                return 0;
            case EFFECT_HANDLER_STEP_126:
                if (EffectContext.handler_counter) return EFFECT_HANDLER_STEP_127;
                break;
            next:
                EffectContext.handler_counter--;
                return EFFECT_HANDLER_STEP_126;
        }
    }
    FORBID_SUMMONS(args->player);
    return 0;
}
