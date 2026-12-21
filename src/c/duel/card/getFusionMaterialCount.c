#include "global.h"
#include "game/card.h"
#include "card_ids.h"

s32 GetFusionMaterialCount(u16 card) {
    if ((u16)IsFusionMonster(card) == 0) return 0;
    switch (card_number_to_id[card]) { // clang-format off
        #include "card_predicates/get_fusion_material_count_5_cases.inc"
        return 5;
        #include "card_predicates/get_fusion_material_count_3_cases.inc"
        return 3;
    } // clang-format on
    return 2;
}
