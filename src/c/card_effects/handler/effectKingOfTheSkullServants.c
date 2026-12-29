#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

u16 ConditionCanActivate(struct CardEffectArgs *args, u32 target);
enum EffectHandlerStep EffectKingOfTheSkullServants(struct CardEffectArgs *args, u32 target)
{
    if (EffectContext.handler_step == EFFECT_HANDLER_STEP_START) {
        if (HasEmptyFieldSlots(args->player)) {
            if (ConditionCanActivate(args, target)) {
                RecordSpecialSummonAskPosition(args->player, args->location, 1, 4);
                return EFFECT_HANDLER_STEP_10;
            }
        }
    }
    return 0;
}
