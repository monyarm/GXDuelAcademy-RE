#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

u16 TestCardFlagAt(s32 location, enum CardFlag flag);

/* whether the card at a location is `id` (0 any), in one of `zones`, and in one of the `states` */
s32 CardMatchesFilter(s32 location, CardId16 id, ZoneMask16 zones, u16 states) {
    u32 place = LOCATION_CARD(location).zone;
    u32 zone = PLACE_ZONE(place);
    u32 face_up = LOCATION_CARD(location).face_up;
    u32 defense = LOCATION_CARD(location).defense_position;

    if (location == LOCATION_NONE) return 0;
    if (states & STATE_IN_EFFECT) {
        if (TestCardFlagAt(location, CARD_FLAG_NEGATED)) return 0;
        if (!TestCardFlagAt(location, CARD_FLAG_ACTIVATED)) return 0;
    }
    if (!HAS_BIT(zones, zone)) return 0;
    if (!HAS_BIT(states, face_up)) return 0;
    if (!(states & STATE_ATTACK << defense)) return 0;
    if (id != 0) {
        if (IS_TOKEN_SLOT(LOCATION_SLOT(location))) return 0;
        if (card_number_to_id[LOCATION_CARD(location).card] != id) return 0;
    }
    return 1;
}
