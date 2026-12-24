#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

/* scrolls as little as possible: the entry goes to the fifth row unless it is above that */
void ScrollToListEntry(u16 entry) {
    u16 last = entry % CARDS_IN_ROW(7, 9, 14, );

    last += 4 * CARDS_IN_ROW(7, 9, 14, );
    if (last >= entry) {
        CardListScreen.scroll[CardListData.active_list].top = 0;
        CardListScreen.scroll[CardListData.active_list].cursor = entry;
    } else {
        CardListScreen.scroll[CardListData.active_list].cursor = last;
        CardListScreen.scroll[CardListData.active_list].top = entry - last;
    }
}
