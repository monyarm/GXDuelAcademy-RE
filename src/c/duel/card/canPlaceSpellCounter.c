#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "card_ids.h"
#include "structs/Duelist.h"
#include "card_predicates/can_place_spell_counter_limit_1_cases.inc"
#include "card_predicates/can_place_spell_counter_limit_3_cases.inc"
#include "card_predicates/can_place_spell_counter_unlimited_cases.inc"

s32 CanPlaceSpellCounter(s32 location) {
    s32 counters = LOCATION_CARD(location).spell_counters;

    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        CAN_PLACE_SPELL_COUNTER_LIMIT_1_CASES
        if (counters > 0) return 0;
        return 1;
        CAN_PLACE_SPELL_COUNTER_LIMIT_3_CASES
        if (counters > 2) return 0;
        return 1;
        CAN_PLACE_SPELL_COUNTER_UNLIMITED_CASES
        return 1;
    }
    return 0;
}
