#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectSoulReversal(struct CardEffectArgs *args) {
    if (!args->negated && args->target_count == 1 &&
        (LOCATION_CARD(args->targets[0]).zone & 0x7F) == ZONE_GRAVEYARD)
        F_0801859C(args->player, args->targets[0], 1, args->location);
    return 0;
}
