#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectDarkMagicianOfChaos(struct CardEffectArgs *args) {
    if (args->target_count == 1 &&
        LOCATION_CARD(args->targets[0]).zone == (((args->player & 1) << 7) & 0x80 | ZONE_GRAVEYARD))
        MoveCardToHand(args->player, args->targets[0], LOCATION_CARD(args->location).card);
    return 0;
}
