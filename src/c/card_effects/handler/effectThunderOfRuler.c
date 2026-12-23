#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectThunderOfRuler(struct CardEffectArgs *args) {
    if (!args->negated) Duelist[OPPONENT(args->player)].skip_battle = 1;
    return 0;
}
