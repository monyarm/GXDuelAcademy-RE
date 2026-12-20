#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 ConditionTakeControl(struct CardEffectArgs *args) {
    if (CountMonsters(OPPONENT(args->player)) != 0) {
        if (CountEmptyFieldSlots(args->player) != 0) return 1;
    }
    return 0;
}
