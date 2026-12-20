#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 ConditionOjamaTrio(struct CardEffectArgs *args, u32 a1) {
    if (ConditionCanActivate(args, a1) != 0) {
        if ((s32)CountEmptyFieldSlots(OPPONENT(args->player)) > 2) return 1;
    }
    return 0;
}
