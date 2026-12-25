#include "global.h"
#include "game/action.h"
#include "game/card.h"
#include "game/effect_list.h"
#include "structs/EffectContext.h"
#include "tokens.h"

s32 EffectScapegoat(struct CardEffectArgs *args, u32 target) {
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (!ConditionScapegoat(args, target)) return 0;
                EffectContext.handler_counter = 4;
                EffectContext.handler_step--;
            case EFFECT_HANDLER_STEP_127:
                if (EffectContext.handler_counter &&
                    SummonTokenInPosition(args->player, args->player, TOKEN_SHEEP, 1))
                    goto next;
                return EFFECT_HANDLER_STEP_10;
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
