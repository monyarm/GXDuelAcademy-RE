#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"

void EndLinksOfKind(u16 location, u16 kind) {
    s32 i, j;

    for (i = 0; i < LOCATION_CARD(location).linked_by_count;) {
        s32 linked_kind = LINK_KIND(LOCATION_CARD(location).linked_by[i]);
        u16 linked = (u8)LOCATION_CARD(location).linked_by[i];

        if (linked_kind == kind) {
            LOCATION_CARD(location).linked_by_count--;
            for (j = i; j < LOCATION_CARD(location).linked_by_count; j++)
                LOCATION_CARD(location).linked_by[j] = LOCATION_CARD(location).linked_by[j + 1];
            if (linked != LOCATION_NONE && LOCATION_CARD(linked).link_target == location) {
                LOCATION_CARD(linked).link_target = LOCATION_NONE;
                LOCATION_CARD(linked).link_kind = 0;
            }
        } else {
            i++;
        }
    }
}
