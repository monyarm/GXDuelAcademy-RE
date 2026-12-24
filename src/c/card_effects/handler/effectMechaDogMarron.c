#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 EffectMechaDogMarron(struct CardEffectArgs *args) {
    if (!args->negated) {
        InflictDamage(OPPONENT(args->player), 1000);
        if (args->event_value_2 != LOCATION_NONE) InflictDamage(args->player, 1000);
    }
    return 0;
}
