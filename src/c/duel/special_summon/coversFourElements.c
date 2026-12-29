#include "global.h"
#include "card_ids.h"
#include "card_types.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"

u16 CardHasAttribute(u32 location, enum Attribute attribute);

/* do these cards have the four attributes WIND, WATER, FIRE and EARTH? Elemental Mistress Doriado counts as
   any one of them */
s32 CoversFourElements(const u8 *locations, s32 count) {
    s32 i;
    u32 found;

    if (count <= 3) return 0;
    found = 0;
    for (i = 0; i < count; i++) {
        switch (card_number_to_id[LOCATION_CARD(locations[i]).card]) {
            case CARD_ELEMENTAL_MISTRESS_DORIADO:
                break;
            default:
                if (CardHasAttribute(locations[i], ATTR_WIND)) found |= 1;
                if (CardHasAttribute(locations[i], ATTR_WATER)) found |= 2;
                if (CardHasAttribute(locations[i], ATTR_FIRE)) found |= 4;
                if (CardHasAttribute(locations[i], ATTR_EARTH)) found |= 8;
                break;
        }
    }
    if (found == 15) return 1;
    for (i = 0; i < count; i++) {
        s32 used = 0;

        switch (card_number_to_id[LOCATION_CARD(locations[i]).card]) {
            case CARD_ELEMENTAL_MISTRESS_DORIADO:
                if (!(found & 1)) {
                    used = 1;
                    found |= 1;
                }
                if (!(found & 2) && !used) {
                    used = 1;
                    found |= 2;
                }
                if (!(found & 4) && !used) {
                    used = 1;
                    found |= 4;
                }
                if (!(found & 8) && !used) found |= 8;
                if (found == 15) return 1;
                break;
        }
    }
    return 0;
}
