#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectGraveyardToDeck(struct CardEffectArgs *args)
{
    s32 i;
    if (!args->negated && args->target_count == 2) {
        CleanupCardActions();
        for (i = 0; i <= 1; i++) {
            if (PLACE_ZONE(LOCATION_CARD(args->targets[i]).zone) == ZONE_GRAVEYARD)
                SendCardToGraveyard(args->targets[i], CARD_DESTINATION_DECK_TOP, args->location);
        }
        ProcessCardActions();
        QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
    }
    return EFFECT_HANDLER_STEP_DONE;
}
