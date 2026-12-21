#include "global.h"
#include "game/card.h"
#include "card_ids.h"

s32 CannotBeSpecialSummoned(u16 card) {
    s32 category;
    if (!CARD_STATS_IS_MONSTER(card_stats[card])) return 0;
    category = CARD_STATS_CATEGORY(card_stats[card]);
    switch (category) {
        case CATEGORY_Normal:
            return 0;
        case CATEGORY_Fusion:
        case CATEGORY_Ritual:
            return 1;
    }
    switch (GetToonClass(card)) {
        case 1:
        case 2:
            return 1;
    }
    switch (card_number_to_id[card]) { // clang-format off
        #include "card_predicates/cannot_be_special_summoned_cases.inc"
        return 1;
    } // clang-format on
    return 0;
}
