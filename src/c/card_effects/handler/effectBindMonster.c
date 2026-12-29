#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectBindMonster(struct CardEffectArgs *args)
{
    if (args->event == STANDBY_PHASE && args->origin == ORIGIN_FACE_UP) {
        if (card_number_to_id[LOCATION_CARD(args->location).card] == CARD_NIGHTMARE_WHEEL)
            InflictDamage(OPPONENT(args->player), 500);
    } else if (args->target_count == 1 && CallCanTarget(args, args->targets[0])) {
        QueueActionParams3(PLAYER_ACTION(args->player, ACTION_LINK_CARD), args->location, args->targets[0],
                           CARD_LINK_WHILE_ON_FIELD);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
