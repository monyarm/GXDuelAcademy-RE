#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void DrawListMenuBox(u32 width);

/* over 9 frames; 1 when it is gone */
s32 CloseListMenuBox(void) {
    switch (CardListScreen.unk_1901) {
        case 0:
            CardListQueue.box_moving = 1;
            CardListScreen.unk_1818_1 = 0;
            CardListScreen.unk_1902 = 0;
            CardListScreen.unk_1901++;
            DrawListMenuBox(8);
            break;
        case 1:
            if (CardListScreen.unk_1902 > 8) {
                if (CardListData.unk_0[CardListData.unk_E188_15]
                        .unk_12C0[CardListData.unk_0[CardListData.unk_E188_15].unk_70C0_12] == 0)
                    CardListScreen.unk_1818_1 = 9;
                CardListQueue.box_moving = 0;
                CardListScreen.unk_1901 = 0;
                CardListScreen.unk_1902 = 0;
                return 1;
            }
            DrawListMenuBox(8 - CardListScreen.unk_1902);
            CardListScreen.unk_1902++;
            break;
    }
    return 0;
}
