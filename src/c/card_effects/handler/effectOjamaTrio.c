#include "global.h"
#include "structs/CardEffectArgs.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/EffectContext.h"
#include "tokens.h"

enum EffectHandlerStep EffectOjamaTrio(struct CardEffectArgs *args)
{
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                EffectContext.handler_counter = 3;
                EffectContext.handler_step--;
            case EFFECT_HANDLER_STEP_127:
                SUMMON_NEXT_TOKEN(
                    SummonTokenInPosition(args->player, OPPONENT(args->player), TOKEN_OJAMA, 1));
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
