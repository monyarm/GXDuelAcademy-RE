#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectUpstartGoblin(struct CardEffectArgs *args) {
    if (CARD_EFFECT_ARGS_NEGATED(args) == 0) {
        DrawCards(args->player, 1);
        GainLifePoints(OPPONENT(args->player), 1000);
    }
    return 0;
}
