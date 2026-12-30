#include "global.h"
#include "card_ids.h"
#include "card_predicates/each_fusion_of_card_and_kind.inc"
#include "card_predicates/each_fusion_of_one_kind.inc"
#include "card_types.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/fusion.h"

static inline s32 CardIdAt(s32 location) {
    return card_number_to_id[LOCATION_CARD(location).card];
}

/* any monsters of the type: all of them are the same material (CheckFusionMaterials counts them) */
#define MATCH_ONE_KIND(monster, type, count)          \
    case monster:                                     \
        if (LOCATION_CARD(at).race == type) return 1; \
        return 0;

/* the card, or a monster of the type; if the card is of that type too, a second one is the other material */
#define MATCH_CARD_AND_KIND(monster, material, type)                                         \
    case monster:                                                                            \
        if (IS_TOKEN_SLOT(LOCATION_SLOT(at))) {                                              \
            if (LOCATION_CARD(at).race == type) return MASK_BIT(0);                          \
        } else if (CardIdAt(at) == material) {                                               \
            if ((found & MASK_BIT(1)) && LOCATION_CARD(at).race == type) return MASK_BIT(0); \
            return MASK_BIT(1);                                                              \
        } else if (LOCATION_CARD(at).race == type) return MASK_BIT(0);                       \
        break;

/* the material of the Fusion Monster `monster` that the card at `at` can be, as its bit; one not `found` yet first */
s32 MatchFusionMaterial(s32 at, s32 monster, u32 found) {
    s32 record = FusionRecordIndex(monster);
    s32 i;

    if (IS_TOKEN_SLOT(LOCATION_SLOT(monster)) || record < 0) return 0;
    switch (CardIdAt(monster)) {
        EACH_FUSION_OF_ONE_KIND(MATCH_ONE_KIND)
        EACH_FUSION_OF_CARD_AND_KIND(MATCH_CARD_AND_KIND)
        default:
            for (i = 0; i < 3; i++)
                if (!(found & MASK_BIT(i)) && CardIdAt(at) == fusion_table[record].materials[i])
                    return MASK_BIT(i);
            for (i = 0; i < 3; i++)
                if (CardIdAt(at) == fusion_table[record].materials[i]) return MASK_BIT(i);
            break;
    }
    return 0;
}
