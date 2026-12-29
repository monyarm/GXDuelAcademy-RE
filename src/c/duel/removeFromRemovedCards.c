#include "global.h"
#include "game/debug.h"
#include "game/duel.h"
#include "structs/Duelist.h"
#include "strings/d_accs_exclude_assertions.h"

/* takes a card out of its owner's removed cards and moves those behind it up */
void RemoveFromRemovedCards(s32 location) {
    u16 owner = LOCATION_PLAYER(location);
    s32 player = LOCATION_PLAYER(LOCATION_CARD(location).zone);
    enum Zone zone = PLACE_ZONE(LOCATION_CARD(location).zone);
    u16 index = LOCATION_CARD(location).zone_index & 0x7F;
    s32 count = Duelist[owner].removed_count;

    ASSERT_LINE(str_d_accs_exclude_c, 63, 1, owner == player);
    ASSERT_LINE(str_d_accs_exclude_c, 64, 2, zone == ZONE_REMOVED);
    ASSERT_LINE(str_d_accs_exclude_c, 65, 3, index < count);
    ASSERT_LINE(str_d_accs_exclude_c, 66, 4, Duelist[owner].removed[index] == location);
    for (; index < Duelist[owner].removed_count - 1; index++) {
        Duelist[owner].removed[index] = Duelist[owner].removed[index + 1];
        LOCATION_CARD(Duelist[owner].removed[index]).zone_index = index;
    }
    Duelist[owner].removed_count = (u16)(Duelist[owner].removed_count - 1);
}
