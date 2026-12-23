#include "global.h"
#include "game/action.h"
#include "card_ids.h"
#include "game/card.h"
#include "structs/Duelist.h"

void ActionAddSpellCounter(void) {
    s32 location = ActionQueue.current.params[0];
    s32 limit = 20;
    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        case CARD_SKILLED_WHITE_MAGICIAN:
        case CARD_SKILLED_DARK_MAGICIAN:
        case CARD_ROYAL_MAGICAL_LIBRARY:
            limit = 3;
            break;
        case CARD_HANNIBAL_NECROMANCER:
        case CARD_BREAKER_THE_MAGICAL_WARRIOR:
            limit = 1;
            break;
    }
    if (LOCATION_CARD(location).spell_counters < limit) LOCATION_CARD(location).spell_counters++;
    ActionQueue.running = 0;
}
