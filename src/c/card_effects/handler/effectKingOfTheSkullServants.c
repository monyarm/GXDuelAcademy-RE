#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 EffectKingOfTheSkullServants(struct CardEffectArgs *args, u32 a1) {
    if (EffectContext.handler_step == 128) {
        if (HasEmptyFieldSlots(args->player)) {
            if (ConditionCanActivate(args, a1) << 16 != 0) {
                RecordMonsterSet(args->player, args->location, 1, 4);
                return 10;
            }
        }
    }
    return 0;
}
