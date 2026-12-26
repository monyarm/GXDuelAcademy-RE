#include "global.h"
#include "game/duel.h"
#include "structs/CardListData.h"

s32 GetCardListLocation(s32 entry) {
    if (entry < CardListData.lists[0].count) return CardListData.lists[0].entries[entry].location;
    return LOCATION_NONE;
}

/* nothing calls these */
s32 F_0800B894(void) {
    return 0;
}

s32 F_0800B898(void) {
    return 0;
}
