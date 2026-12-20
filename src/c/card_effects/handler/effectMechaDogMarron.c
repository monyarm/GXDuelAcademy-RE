#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectMechaDogMarron(struct CardEffectArgs *args) {
    if (CARD_EFFECT_ARGS_NEGATED(args) == 0) {
        InflictDamage(OPPONENT(args->player), 1000);
        if (args->unk_6 != LOCATION_NONE) InflictDamage(args->player, 1000);
    }
    return 0;
}
