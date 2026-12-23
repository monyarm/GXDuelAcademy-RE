#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void F_080C195C(void);

#define ENTRY_COUNT CardListData.unk_0[0].unk_12C0[CardListData.unk_0[0].unk_70C0_12]
#define SCROLL      (CardListScreen.scroll[CardListData.unk_E188_15])

/* keeps the trunk's list inside its entries after one of them is gone */
void ClampTrunkScroll(void) {
    if (ENTRY_COUNT <= 4) {
        SCROLL.top = 0;
        if ((u8)SCROLL.cursor >= (u32)ENTRY_COUNT) {
            SCROLL.cursor = ENTRY_COUNT - 1;
            F_080C195C();
        }
    } else if (SCROLL.top > ENTRY_COUNT - 5) {
        SCROLL.top = (u16)(ENTRY_COUNT - 5);
    }
}
