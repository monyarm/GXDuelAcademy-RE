#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectJustDesserts(struct CardEffectArgs *args) {
    s32 count;
    count = CountMonsters(OPPONENT(CARD_EFFECT_ARGS_PLAYER_SHIFT(args)));
    if (!CARD_EFFECT_ARGS_NEGATED(args) && count > 0) {
        InflictDamage(OPPONENT(CARD_EFFECT_ARGS_PLAYER_SHIFT(args)), count * 500);
    }
    return 0;
}
