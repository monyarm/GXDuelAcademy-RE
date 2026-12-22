#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionSelfDestructButton(struct CardEffectArgs *args) {
    s32 mine = Duelist[args->player].life_points;
    s32 theirs = Duelist[OPPONENT(args->player)].life_points;
    if (mine + 7000 > theirs) return 0;
    return 1;
}
