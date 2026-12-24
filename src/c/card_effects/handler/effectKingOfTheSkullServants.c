#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 EffectKingOfTheSkullServants(struct CardEffectArgs *args, u32 a1) {
    if (EffectContext.handler_step == EFFECT_HANDLER_STEP_START) {
        if (HasEmptyFieldSlots(args->player)) {
            if (ConditionCanActivate(args, a1) << 16 != 0) {
                RecordSpecialSummonAskPosition(args->player, args->location, 1, 4);
                return EFFECT_HANDLER_STEP_10;
            }
        }
    }
    return 0;
}
