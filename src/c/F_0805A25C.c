#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
u16 F_0805A13C(u32, u32, u32, u32, u32, u32);

u16 F_0805A25C(u8 a0, u32 a1, u32 a2) {
    u32 is_contract = 1;

    switch (card_number_to_id[LOCATION_CARD(EffectContext.unk_7D8).card]) {
        case CARD_CONTRACT_WITH_THE_ABYSS:
        case CARD_CONTRACT_WITH_THE_ABYSS + 126: /* a cut card */
            break;
        default:
            is_contract = 0;
    }
    return F_0805A13C(0, a0, a1, a2, 1, is_contract);
}
