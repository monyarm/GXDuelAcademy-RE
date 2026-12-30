#include "global.h"
#include "structs/FusionRecord.h"
#include "card_ids.h"
#include "card_predicates/each_fusion_of_one_kind.inc"
#include "game/card.h"
#include "game/fusion.h"

#define REFUSE_FEWER(monster, type, count) \
    case monster:                          \
        if (chosen < count) return 0;      \
        break;

static inline s32 HasFreeZone(s32 player) {
    return CountEmptyFieldSlots(player) > 0;
}

/* whether the listed cards of the player include all materials of the Fusion Monster at `monster`, and if `exact`,
   nothing else */
s32 CheckFusionMaterials(s32 player, u8 monster, u8 *cards, s32 count, u16 exact) {
    s32 chosen = 0;
    s32 record = FusionRecordIndex(monster);
    s32 has_free_zone = HasFreeZone(player);
    s32 i, found;

    if (IS_TOKEN_SLOT((u8)LOCATION_SLOT(monster)) || record < 0) return 0;
    found = fusion_table[record].material_count == 2 ? MASK_BIT(2) : 0;
    for (i = 0; i < count; i++) {
        s32 at = cards[i];
        s32 material;

        switch (PLACE_ZONE(LOCATION_CARD(at).zone)) {
            case ZONE_MONSTER:
            case ZONE_HAND:
            case ZONE_GRAVEYARD:
                break;
            default:
                return 0;
        }
        if (LOCATION_PLAYER((u16)LOCATION_CARD(at).zone) != player) return 0;
        material = MatchFusionMaterial(at, monster, found);
        if (material > 0) {
            found |= material;
            chosen++;
            if (PLACE_ZONE(LOCATION_CARD(at).zone) == ZONE_MONSTER) has_free_zone = 1;
            if (exact && chosen > fusion_table[record].material_count) return 0;
        } else if (exact) return 0;
    }
    switch (card_number_to_id[LOCATION_CARD(monster).card]) {
        EACH_FUSION_OF_ONE_KIND(REFUSE_FEWER)
        default:
            if (found != (MASK_BIT(0) | MASK_BIT(1) | MASK_BIT(2))) return 0;
            break;
    }
    if (!has_free_zone) return 0;
    if (exact) {
        s32 needed = fusion_table[record].material_count;

        if (chosen > needed) return 0;
        if (chosen < needed) return 0;
    } else {
        s32 needed = fusion_table[record].material_count;

        if (chosen < needed) return 0;
    }
    return 1;
}
