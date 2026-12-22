#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectGraveyardToHand(struct CardEffectArgs *args) {
    if (!CARD_EFFECT_ARGS_NEGATED(args) && CARD_EFFECT_ARGS_TARGET_COUNT(args) == 1) {
        u32 owner = LOCATION_PLAYER(LOCATION_CARD(args->target).zone);
        u32 slot = LOCATION_SLOT(LOCATION_CARD(args->target).zone);
        if (owner == args->player && slot == ZONE_GRAVEYARD)
            F_08018570(args->player, args->target, args->location);
    }
    return 0;
}
