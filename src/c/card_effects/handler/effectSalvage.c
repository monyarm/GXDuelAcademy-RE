#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectSalvage(struct CardEffectArgs *args)
{
    s32 i;
    if (!args->negated) {
        CleanupCardActions();
        for (i = 0; i <= 1; i++) {
            s32 location = args->targets[i];
            if (LOCATION_CARD(location).zone == PLAYER_ZONE(args->player, ZONE_GRAVEYARD))
                SendCardToGraveyard(location, CARD_DESTINATION_HAND, args->location);
        }
        ProcessCardActions();
    }
    return EFFECT_HANDLER_STEP_DONE;
}
