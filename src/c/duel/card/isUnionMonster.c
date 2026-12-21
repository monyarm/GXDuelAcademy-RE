#include "global.h"
#include "game/card.h"
#include "card_ids.h"

s32 IsUnionMonster(u16 card) {
    switch (card_number_to_id[card]) { // clang-format off
        #include "card_predicates/is_union_monster_cases.inc"
        return 1;
    } // clang-format on
    return 0;
}
