#include "global.h"
#include "card_ids.h"
#include "card_types.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/fusion.h"

static inline s32 CardIdAt(s32 location) {
    return card_number_to_id[LOCATION_CARD(location).card];
}

/* the material of the Fusion Monster `monster` that the card at `at` can be, as its bit; one not `found` yet first */
s32 MatchFusionMaterial(s32 at, s32 monster, u32 found) {
    s32 record = FusionRecordIndex(monster);
    s32 i;

    if (IS_TOKEN_SLOT(LOCATION_SLOT(monster)) || record < 0) return 0;
    switch (CardIdAt(monster)) {
        case CARD_F_G_D:
            if (LOCATION_CARD(at).race == TYPE_DRAGON) return 1;
            return 0;
        case CARD_UFOROID_FIGHTER:
            if (IS_TOKEN_SLOT(LOCATION_SLOT(at))) {
                if (LOCATION_CARD(at).race == TYPE_WARRIOR) return MASK_BIT(0);
            } else if (CardIdAt(at) == CARD_UFOROID) {
                if ((found & MASK_BIT(1)) && LOCATION_CARD(at).race == TYPE_WARRIOR) return MASK_BIT(0);
                return MASK_BIT(1);
            } else if (LOCATION_CARD(at).race == TYPE_WARRIOR) return MASK_BIT(0);
            break;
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
