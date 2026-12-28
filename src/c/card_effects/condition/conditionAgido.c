#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 ConditionAgido(struct CardEffectArgs *args, u32 target) {
    if (ConditionCanActivate(args, target)) {
        if (HasEmptyFieldSlots(args->player)) return 1;
    }
    return 0;
}
