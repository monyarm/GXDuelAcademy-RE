#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "tokens.h"

s32 SummonTokenAskPosition(u32 player, u32 owner, enum Token token);
enum EffectHandlerStep EffectCobraJar(struct CardEffectArgs *args, u32 target)
{
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (!ConditionCanActivate(args, target)) return 0;
                if (CountEmptyFieldSlots(OPPONENT(args->player)) <= 0) return 0;
                EffectContext.handler_counter = 1;
                EffectContext.handler_step--;
            case EFFECT_HANDLER_STEP_127:
                if (EffectContext.handler_counter == 0) break;
                if (SummonTokenAskPosition(args->player, args->player, TOKEN_POISONOUS_SNAKE)) goto next;
                break;
            case EFFECT_HANDLER_STEP_126:
                if (EffectContext.handler_counter) return EFFECT_HANDLER_STEP_127;
                break;
            next:
                EffectContext.handler_counter--;
                return EFFECT_HANDLER_STEP_126;
        }
    }
    return 0;
}
