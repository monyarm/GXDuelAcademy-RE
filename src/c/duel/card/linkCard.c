#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"

/* links the card at `from` to the one at `to` */
void LinkCard(u32 a0, u16 kind, u16 from, u16 to) {
    LOCATION_CARD(from).link_target = to;
    LOCATION_CARD(from).link_kind = kind;
    if (LOCATION_CARD(to).linked_by_count <= 15u) {
        LOCATION_CARD(to).linked_by[LOCATION_CARD(to).linked_by_count] = (u8)from | (u8)kind << 8;
        LOCATION_CARD(to).linked_by_count++;
    }
}
