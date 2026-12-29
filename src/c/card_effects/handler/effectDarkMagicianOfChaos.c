#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectDarkMagicianOfChaos(struct CardEffectArgs *args)
{
    if (args->target_count == 1 &&
        LOCATION_CARD(args->targets[0]).zone == PLAYER_ZONE(args->player & 1, ZONE_GRAVEYARD))
        MoveCardToHand(args->player, args->targets[0], LOCATION_CARD(args->location).card);
    return EFFECT_HANDLER_STEP_DONE;
}
