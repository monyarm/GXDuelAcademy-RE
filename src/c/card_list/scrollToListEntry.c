#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

#define PER_VIEW(big, medium, small)                            \
    (CardListScreen.view == LIST_VIEW_HALVES           ? big    \
     : CardListScreen.view == LIST_VIEW_SMALL_PICTURES ? medium \
                                                       : small)

/* scrolls as little as possible: the entry goes to the fifth row unless it is above that */
void ScrollToListEntry(u16 entry) {
    u16 last = entry % PER_VIEW(7, 9, 14);

    last += 4 * PER_VIEW(7, 9, 14);
    if (last >= entry) {
        CardListScreen.scroll[CardListData.active_list].top = 0;
        CardListScreen.scroll[CardListData.active_list].cursor = entry;
    } else {
        CardListScreen.scroll[CardListData.active_list].cursor = last;
        CardListScreen.scroll[CardListData.active_list].top = entry - last;
    }
}
