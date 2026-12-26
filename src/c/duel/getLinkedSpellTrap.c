#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"

/* linked with kind 6; LOCATION_NONE without one */
s32 GetLinkedSpellTrap(s32 location) {
    s32 i;

    for (i = 0; i < LOCATION_CARD(location).linked_by_count; i++) {
        u16 link = LOCATION_CARD(location).linked_by[i];
        s32 kind = HIGH_BYTE(link);
        u8 linked = link;

        if (kind == 6 && LOCATION_SLOT(LOCATION_CARD(linked).zone) == ZONE_SPELL_TRAP) return linked;
    }
    return LOCATION_NONE;
}
