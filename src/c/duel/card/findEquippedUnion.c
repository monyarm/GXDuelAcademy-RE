#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"

s32 FindEquippedUnion(s32 location) {
    s32 i;

    for (i = 0; i < LOCATION_CARD(location).linked_by_count; i++) {
        u8 link = LOCATION_CARD(location).linked_by[i];
        u32 kind = HIGH_BYTE(LOCATION_CARD(location).linked_by[i]) & 15;

        if (kind == 2) return link;
    }
    return LOCATION_NONE;
}
