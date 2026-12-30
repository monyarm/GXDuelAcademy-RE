#include "global.h"
#include "game/duel.h"
#include "structs/CardListData.h"

s32 GetCardListLocation(s32 entry) {
    if (entry < CardListData.lists[0].count) return CardListData.lists[0].entries[entry].location;
    return LOCATION_NONE;
}

/* nothing calls these */
s32 CardListStub1(void) {
    return 0;
}

s32 CardListStub2(void) {
    return 0;
}
