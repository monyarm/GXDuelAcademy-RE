#include "global.h"
#include "game/card.h"
#include "card_ids.h"
#include "card_predicates/each_fusion_material_count.inc"

#define RETURN(count) return count;

s32 GetFusionMaterialCount(u16 card) {
    if ((u16)IsFusionMonster(card) == 0) return 0;
    switch (card_number_to_id[card]) { EACH_FUSION_MATERIAL_COUNT(RETURN) }
    return 2;
}
