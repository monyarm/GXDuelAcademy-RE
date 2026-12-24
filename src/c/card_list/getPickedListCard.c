#include "global.h"
#include "structs/CardListData.h"

/* 0 unless the list is one to pick a card from */
s32 GetPickedListCard(void) {
    struct CardListEntry entry;

    if (CardListData.unk_E188_11 == 4) {
        entry = CardListData.unk_0[1].entries[0];
        return entry.card;
    }
    return 0;
}
