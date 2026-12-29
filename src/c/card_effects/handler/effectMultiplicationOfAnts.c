#include "global.h"
#include "tokens.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

/* it returns nothing: the original tests what is left in r0 */
s32 SummonTokenAskPosition(u32 player, u32 to_player, enum Token token);

/* Special Summons 2 Army Ant Tokens */
enum EffectHandlerStep EffectMultiplicationOfAnts(struct CardEffectArgs *args)
{
    if (args->negated) return 0;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            if (!REGION_JP && args->target_count != 1) return 0;
            EffectContext.handler_counter = 2;
            EffectContext.handler_step--;
        case EFFECT_HANDLER_STEP_127:
            SUMMON_NEXT_TOKEN(SummonTokenAskPosition(args->player, args->player, TOKEN_ARMY_ANT));
            break;
        case EFFECT_HANDLER_STEP_126:
            if (EffectContext.handler_counter != 0) return EFFECT_HANDLER_STEP_127;
            break;
        next:
            EffectContext.handler_counter--;
            return EFFECT_HANDLER_STEP_126;
    }
    return 0;
}
