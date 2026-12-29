#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
u16 GetMonsterCardNumber(u32 player, u32 slot);
enum EffectHandlerStep EffectCut5246(struct CardEffectArgs *args)
{
    if (args->target_count == 1 && GetMonsterCardNumber(args->targets[0], 0)) return EFFECT_HANDLER_STEP_DONE;
    return EFFECT_HANDLER_STEP_DONE;
}
