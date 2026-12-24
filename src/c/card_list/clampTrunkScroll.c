#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void F_080C195C(void);

#define ENTRY_COUNT CardListData.lists[0].group_counts[CardListData.lists[0].group]
#define SCROLL      (CardListScreen.scroll[CardListData.active_list])

/* after one of its entries is gone */
void ClampTrunkScroll(void) {
    if (ENTRY_COUNT <= 4) {
        SCROLL.top = 0;
        if (SCROLL.cursor >= (u32)ENTRY_COUNT) {
            SCROLL.cursor = ENTRY_COUNT - 1;
            F_080C195C();
        }
    } else if (SCROLL.top > ENTRY_COUNT - 5) {
        SCROLL.top = ENTRY_COUNT - 5;
    }
}
