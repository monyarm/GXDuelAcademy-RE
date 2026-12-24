#include "global.h"
#include "structs/CardListData.h"

/* 0 unless the list is one to pick a card from */
s32 GetPickedListCard(void) {
    struct CardListEntry entry;

    if (CardListData.screen == LIST_SCREEN_TRUNK_LIST) {
        entry = CardListData.lists[1].entries[0];
        return entry.card;
    }
    return 0;
}
