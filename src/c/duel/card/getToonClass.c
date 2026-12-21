#include "global.h"
#include "game/card.h"
#include "card_ids.h"
#include "card_predicates/get_toon_class_1_cases.inc"
#include "card_predicates/get_toon_class_2_cases.inc"
#include "card_predicates/get_toon_class_3_cases.inc"

s32 GetToonClass(u16 card) {
    switch (card_number_to_id[card]) {
        GET_TOON_CLASS_1_CASES
        return 1;
        GET_TOON_CLASS_2_CASES
        return 2;
        GET_TOON_CLASS_3_CASES
        return 3;
    }
    return 0;
}
