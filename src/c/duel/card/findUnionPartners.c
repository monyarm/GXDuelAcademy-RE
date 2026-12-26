#include "global.h"
#include "structs/TextState.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/UnionPartners.h"

/* -1 without one */
s32 FindUnionPartners(s32 location) {
    u32 i;

    for (i = 0; i < 12; i++)
        if (union_partners[i].monster == card_number_to_id[LOCATION_CARD(location).card]) return i;
    return -1;
}
