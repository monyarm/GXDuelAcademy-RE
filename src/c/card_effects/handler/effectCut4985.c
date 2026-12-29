#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectCut4985(struct CardEffectArgs *args)
{
    if (!args->negated && args->target_count == 1) return EFFECT_HANDLER_STEP_DONE;
    return EFFECT_HANDLER_STEP_DONE;
}
