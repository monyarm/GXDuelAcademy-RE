#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 ConditionTakeControl(struct CardEffectArgs *args) {
    if (HasMonsters(OPPONENT(args->player))) {
        if (HasEmptyFieldSlots(args->player)) return 1;
    }
    return 0;
}
