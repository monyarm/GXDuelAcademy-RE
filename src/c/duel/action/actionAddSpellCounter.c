#include "global.h"
#include "card_predicates/can_place_spell_counter_limit_3_cases.inc"
#include "card_predicates/can_place_spell_counter_limit_1_cases.inc"
#include "game/action.h"
#include "card_ids.h"
#include "game/card.h"
#include "structs/Duelist.h"

void ActionAddSpellCounter(void) {
    s32 location = ActionQueue.current.params[0];
    s32 limit = 20;
    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        CAN_PLACE_SPELL_COUNTER_LIMIT_3_CASES
        limit = 3;
        break;
        CAN_PLACE_SPELL_COUNTER_LIMIT_1_CASES
        limit = 1;
        break;
    }
    if (LOCATION_CARD(location).spell_counters < limit) LOCATION_CARD(location).spell_counters++;
    ActionQueue.running = 0;
}
