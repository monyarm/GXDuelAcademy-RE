#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 EffectKingOfTheSkullServants(struct CardEffectArgs *args, u32 a1) {
    if (EffectContext.handler_step == 128) {
        if (CountEmptyFieldSlots(args->player) != 0) {
            if (ConditionCanActivate(args, a1) << 16 != 0) {
                RecordMonsterSet(args->player, args->location, 1, 4);
                return 10;
            }
        }
    }
    return 0;
}
