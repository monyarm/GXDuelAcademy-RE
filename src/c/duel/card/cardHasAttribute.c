#include "global.h"
#include "card_ids.h"
#include "card_types.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

/* Elemental Mistress Doriado has the four elements besides her own attribute */
s32 CardHasAttribute(s32 location, s32 attribute) {
    if (location != LOCATION_NONE) {
        if (!IS_TOKEN_SLOT_U32(LOCATION_SLOT(location)) &&
            card_number_to_id[LOCATION_CARD(location).card] == CARD_ELEMENTAL_MISTRESS_DORIADO) {
            switch (attribute) {
                case ATTR_WATER:
                case ATTR_FIRE:
                case ATTR_EARTH:
                case ATTR_WIND:
                    return 1;
            }
        }
        if (LOCATION_CARD(location).attribute == attribute) return 1;
    }
    return 0;
}
