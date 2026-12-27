#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
u16 CheckFusionMaterials(u32, u32, u32, u32, u32, u32);

u16 CheckContractFusionMaterials(u8 monster, u32 materials, u32 count) {
    u32 is_contract = 1;

    switch (card_number_to_id[LOCATION_CARD(EffectContext.listing_location).card]) {
        case CARD_CONTRACT_WITH_THE_ABYSS:
        case CARD_EARTH_CHANT:
            break;
        default:
            is_contract = 0;
    }
    return CheckFusionMaterials(0, monster, materials, count, 1, is_contract);
}
