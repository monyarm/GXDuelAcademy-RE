#include "global.h"
#include "game/card.h"
#include "card_ids.h"

s32 GetToonClass(u16 card) {
    switch (card_number_to_id[card]) { // clang-format off
        #include "card_predicates/get_toon_class_1_cases.inc"
        return 1;
        #include "card_predicates/get_toon_class_2_cases.inc"
        return 2;
        #include "card_predicates/get_toon_class_3_cases.inc"
        return 3;
    } // clang-format on
    return 0;
}
