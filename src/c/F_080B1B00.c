#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void F_080ADABC(u32 width);

/* closes the menu's box in 9 frames; 1 when it is gone */
s32 F_080B1B00(void) {
    switch (CardListScreen.unk_1901) {
        case 0:
            CardListQueue.unk_0_0 = 1;
            CardListScreen.unk_1818_1 = 0;
            CardListScreen.unk_1902 = 0;
            CardListScreen.unk_1901++;
            F_080ADABC(8);
            break;
        case 1:
            if (CardListScreen.unk_1902 > 8) {
                if (CardListData.unk_0[CardListData.unk_E188_15]
                        .unk_12C0[CardListData.unk_0[CardListData.unk_E188_15].unk_70C0_12] == 0)
                    CardListScreen.unk_1818_1 = 9;
                CardListQueue.unk_0_0 = 0;
                CardListScreen.unk_1901 = 0;
                CardListScreen.unk_1902 = 0;
                return 1;
            }
            F_080ADABC(8 - CardListScreen.unk_1902);
            CardListScreen.unk_1902++;
            break;
    }
    return 0;
}
