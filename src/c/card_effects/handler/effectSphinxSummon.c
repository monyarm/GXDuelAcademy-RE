#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectSphinxSummon(struct CardEffectArgs *args)
{
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_ANDRO_SPHINX:
            InflictDamage(OPPONENT(args->player), HalfRoundedUp(LOCATION_CARD(args->event_value_2).atk));
            break;
        case CARD_SPHINX_TELEIA:
            InflictDamage(OPPONENT(args->player), HalfRoundedUp(LOCATION_CARD(args->event_value_2).def));
            break;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
