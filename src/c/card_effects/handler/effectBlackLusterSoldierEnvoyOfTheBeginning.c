#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectBlackLusterSoldierEnvoyOfTheBeginning(struct CardEffectArgs *args)
{
    if (args->target_count == 1 && LOCATION_SLOT(LOCATION_CARD(args->targets[0]).zone) == ZONE_MONSTER)
        BanishCard(args->player, args->targets[0], LOCATION_CARD(args->location).card);
    QueueActionParams(PLAYER_ACTION(args->player, ACTION_CLEAR_CARD_FLAG), args->location,
                      CARD_FLAG_ONCE_PER_TURN_EFFECT);
    QueueActionParams(PLAYER_ACTION(args->player, ACTION_CLEAR_CARD_FLAG), args->location,
                      CARD_FLAG_ONCE_PER_TURN_EFFECT_2);
    return EFFECT_HANDLER_STEP_DONE;
}
