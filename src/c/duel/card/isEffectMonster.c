#include "global.h"
#include "game/card.h"
#include "card_ids.h"
#include "card_predicates/is_effect_monster_cases.inc"

s32 IsEffectMonster(u16 card) {
    if (!CARD_STATS_IS_MONSTER(card_stats[card])) return 0;
    if (CARD_STATS_CATEGORY(card_stats[card]) == CATEGORY_Effect) return 1;
    switch (card_number_to_id[card]) {
        IS_EFFECT_MONSTER_CASES
        return 1;
    }
    return 0;
}
