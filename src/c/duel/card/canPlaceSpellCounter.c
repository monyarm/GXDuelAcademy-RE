#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "card_ids.h"
#include "structs/Duelist.h"

s32 CanPlaceSpellCounter(s32 location) {
    s32 counters = LOCATION_CARD(location).spell_counters;

    switch (card_number_to_id[LOCATION_CARD(location).card]) { // clang-format off
        #include "card_predicates/can_place_spell_counter_limit_1_cases.inc"
        if (counters > 0) return 0;
        return 1;
        #include "card_predicates/can_place_spell_counter_limit_3_cases.inc"
        if (counters > 2) return 0;
        return 1;
        #include "card_predicates/can_place_spell_counter_unlimited_cases.inc"
        return 1;
    } // clang-format on
    return 0;
}
