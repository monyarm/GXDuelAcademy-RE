#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectChangeAttribute(struct CardEffectArgs *args)
{
    QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_EFFECT_VALUE), args->location, args->targets[0]);
    if (card_number_to_id[LOCATION_CARD(args->location).card] == CARD_HOMUNCULUS_THE_ALCHEMIC_BEING)
        QueueUseOncePerTurnEffect(args->location);
    return EFFECT_HANDLER_STEP_DONE;
}
