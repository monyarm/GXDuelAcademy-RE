#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectChangeAttribute(struct CardEffectArgs *args) {
    QueueActionParams(CARD_EFFECT_ARGS_PLAYER(args) ? ACTION_PLAYER_1 | 61 : 61, args->location,
                      args->target);
    if (card_number_to_id[LOCATION_CARD(args->location).card] == CARD_HOMUNCULUS_THE_ALCHEMIC_BEING)
        F_08018850(args->location);
    return 0;
}
