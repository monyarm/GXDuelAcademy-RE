#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionHeavySlump(struct CardEffectArgs *args) {
    if (Duelist[OPPONENT(args->player)].hand_count > 7u) return 1;
    return 0;
}
