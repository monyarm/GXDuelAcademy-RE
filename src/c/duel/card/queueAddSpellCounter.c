#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

s32 CanPlaceSpellCounter(s32 location);

/* queues one more Spell Counter for a card; returns its new count, 0 when it takes no more. The fourth counter
   makes Tower of Babel go off (unless its effect is negated) */
s32 QueueAddSpellCounter(s32 location) {
    u8 counters = LOCATION_CARD(location).spell_counters;

    if (!(u16)CanPlaceSpellCounter(location)) return 0;
    QueueActionParams(ACTION_REFRESH_SELECTED_CARD, (u16)location, 1);
    if (card_number_to_id[LOCATION_CARD(location).card] == CARD_TOWER_OF_BABEL && counters == 3 &&
        !TestCardFlagAt(location, CARD_FLAG_NEGATED)) {
        QueueActionParams(ACTION_SET_SPELL_COUNTERS, (u16)location, 4);
        return 4;
    }
    QueueActionParam(ACTION_ADD_SPELL_COUNTER, (u16)location);
    return counters + 1;
}
