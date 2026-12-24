#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

#define PER_VIEW(big, medium, small) \
    (CardListScreen.unk_180C_1 == 1 ? big : CardListScreen.unk_180C_1 == 3 ? medium : small)

/* scrolls as little as possible: the entry goes to the fifth row unless it is above that */
void ScrollToListEntry(u16 entry) {
    u16 last = entry % PER_VIEW(7, 9, 14);

    last += 4 * PER_VIEW(7, 9, 14);
    if (last >= entry) {
        CardListScreen.scroll[CardListData.unk_E188_15].top = 0;
        CardListScreen.scroll[CardListData.unk_E188_15].cursor = entry;
    } else {
        CardListScreen.scroll[CardListData.unk_E188_15].cursor = last;
        CardListScreen.scroll[CardListData.unk_E188_15].top = entry - last;
    }
}
