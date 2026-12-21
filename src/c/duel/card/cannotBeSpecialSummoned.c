#include "global.h"
#include "game/card.h"
#include "card_categories.h"
#include "card_ids.h"
#include "card_predicates/cannot_be_special_summoned_cases.inc"

s32 CannotBeSpecialSummoned(u16 card) {
    s32 category;
    if (!CARD_STATS_IS_MONSTER(card_stats[card])) return 0;
    category = CARD_STATS_CATEGORY(card_stats[card]);
    switch (category) {
        case CATEGORY_Normal:
            return 0;
            IS_EXTRA_DECK_CATEGORY_CASES
            IS_NON_STANDARD_CATEGORY_CASES
            return 1;
    }
    switch (GetToonClass(card)) {
        case 1:
        case 2:
            return 1;
    }
    switch (card_number_to_id[card]) {
        CANNOT_BE_SPECIAL_SUMMONED_CASES
        return 1;
    }
    return 0;
}
