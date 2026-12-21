#include "global.h"
#include "game/card.h"
#include "card_ids.h"
#include "card_predicates/get_fusion_material_count_5_cases.inc"
#include "card_predicates/get_fusion_material_count_3_cases.inc"

s32 GetFusionMaterialCount(u16 card) {
    if ((u16)IsFusionMonster(card) == 0) return 0;
    switch (card_number_to_id[card]) {
        GET_FUSION_MATERIAL_COUNT_5_CASES
        return 5;
        GET_FUSION_MATERIAL_COUNT_3_CASES
        return 3;
    }
    return 2;
}
