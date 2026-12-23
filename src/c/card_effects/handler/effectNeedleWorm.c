#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectNeedleWorm(struct CardEffectArgs *args) {
    if (!args->negated) F_0801AB64(OPPONENT(args->player), 5, 1);
    return 0;
}
/* nothing refers to it */
s32 EffectNegatedOnly(struct CardEffectArgs *args) {
    if (args->negated) return 0;
    return 0;
}
