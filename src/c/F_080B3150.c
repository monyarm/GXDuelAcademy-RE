#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void F_080B2BC0(void);

void F_080B3150(void) {
    if (CardListData.lists[0].group_counts[CardListData.lists[0].group] == 0) CardListScreen.unk_1814(0);
    else {
        CardListScreen.scroll[0].unk_0_0 = 1;
        CardListScreen.scroll[0].unk_0_1 = 0;
    }
    F_080B2BC0();
}
