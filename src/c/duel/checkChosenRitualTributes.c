#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/ritual.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

RitualCheck16 CheckRitualSummon(u32, u32, u32, u32, u32, u32);

RitualCheck16 CheckChosenRitualTributes(u8 monster, u32 tributes, u32 count) {
    u32 must_be_exact = 1;

    switch (card_number_to_id[LOCATION_CARD(EffectContext.listing_location).card]) {
        case CARD_CONTRACT_WITH_THE_ABYSS:
        case CARD_EARTH_CHANT:
            break;
        default:
            must_be_exact = 0;
    }
    return CheckRitualSummon(0, monster, tributes, count, 1, must_be_exact);
}
