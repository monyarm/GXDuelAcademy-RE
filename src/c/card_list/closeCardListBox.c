#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void F_080B0EB4(u16 frame);

/* slides a box of the card list away; returns 1 when it is gone */
s32 CloseCardListBox(void) {
    switch (CardListScreen.unk_1901) {
        case 0:
            CardListQueue.unk_0_0 = 1;
            CardListScreen.unk_1818_1 = 0;
            CardListScreen.unk_1902 = 0;
            CardListScreen.unk_1901++;
            F_080B0EB4(8);
            break;
        case 1:
            if (CardListScreen.unk_1902 > 8) {
                if (CardListScreen.unk_1822_6) CardListScreen.unk_1818_1 = 11;
                else if (CardListData.unk_0[CardListData.unk_E188_15]
                             .unk_12C0[CardListData.unk_0[CardListData.unk_E188_15].unk_70C0_12] == 0)
                    CardListScreen.unk_1818_1 = 9;
                CardListQueue.unk_0_0 = 0;
                CardListScreen.unk_1901 = 0;
                CardListScreen.unk_1902 = 0;
                return 1;
            }
            F_080B0EB4(8 - CardListScreen.unk_1902);
            CardListScreen.unk_1902++;
            break;
    }
    return 0;
}
