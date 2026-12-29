#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectSoulReversal(struct CardEffectArgs *args)
{
    if (!args->negated && args->target_count == 1 &&
        PLACE_ZONE(LOCATION_CARD(args->targets[0]).zone) == ZONE_GRAVEYARD)
        ReturnCardToDeck(args->player, args->targets[0], 1, args->location);
    return EFFECT_HANDLER_STEP_DONE;
}
