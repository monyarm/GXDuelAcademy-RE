#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectRecoverFromGraveyard(struct CardEffectArgs *args)
{
    s32 i;
    if (!args->negated) {
        CleanupCardActions();
        for (i = 0; i < args->target_count; i++) {
            u8 location = args->targets[i];
            if (PLACE_ZONE(LOCATION_U8_CARD(location).zone) == ZONE_GRAVEYARD)
                SendCardToGraveyard(location, CARD_MOVE_BY(args->player) | CARD_DESTINATION_HAND,
                                    args->location);
        }
        ProcessCardActions();
    }
    return EFFECT_HANDLER_STEP_DONE;
}
