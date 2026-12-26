#include "global.h"
#include "game/duel.h"
#include "structs/CardListData.h"

/* the opponent's cards by their mark, before all others */
s32 GetMarkSortKey(const struct CardListEntry *entry) {
    s32 key;

    if (LOCATION_U8_PLAYER(entry->location)) key = entry->mark + 1;
    else key = 0;
    return key;
}
