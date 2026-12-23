#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectPrimalSeed(struct CardEffectArgs *args) {
    s32 i;
    if (!args->negated && args->target_count == 2) {
        CleanupCardActions();
        for (i = 0; i <= 1; i++) {
            if (LOCATION_CARD(args->targets[i]).zone == PLAYER_ZONE(args->player, ZONE_REMOVED))
                SendCardToGraveyard(args->targets[i], CARD_DESTINATION_HAND, args->location);
        }
        ProcessCardActions();
    }
    return 0;
}
