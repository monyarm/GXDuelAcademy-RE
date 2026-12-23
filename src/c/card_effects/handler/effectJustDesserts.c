#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectJustDesserts(struct CardEffectArgs *args) {
    s32 count;
    count = CountMonsters(OPPONENT(args->player));
    if (!args->negated && count > 0) {
        InflictDamage(OPPONENT(args->player), count * 500);
    }
    return 0;
}
