#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "card_ids.h"
#include "structs/Duelist.h"

s32 CanBeNormalSummoned(s32 location) {
    u32 card = LOCATION_CARD(location).card;
    if (!CARD_STATS_IS_MONSTER(card_stats[card])) return 0;
    if (CARD_STATS_CATEGORY(card_stats[card]) == CATEGORY_Ritual ||
        CARD_STATS_CATEGORY(card_stats[card]) == CATEGORY_Fusion)
        return 0;
    switch (GetToonClass(card)) {
        case 1:
        case 2:
            return 0;
    }
    switch (card_number_to_id[card]) { // clang-format off
        #include "card_predicates/can_be_normal_summoned_cases.inc"
        return 0;
    } // clang-format on
    return 1;
}
