#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectGraveyardToHand(struct CardEffectArgs *args)
{
    if (!args->negated && args->target_count == 1) {
        u32 owner = LOCATION_PLAYER(LOCATION_CARD(args->targets[0]).zone);
        enum Zone slot = LOCATION_SLOT(LOCATION_CARD(args->targets[0]).zone);
        if (owner == args->player && slot == ZONE_GRAVEYARD)
            MoveCardToHand(args->player, args->targets[0], args->location);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
