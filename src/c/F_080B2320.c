#include "global.h"
#include "structs/CardListScreen.h"
#include "game/card_list.h"

void F_080B0AB8(void);
void F_080B0EB4(s32);

s32 F_080B2320(void) {
    switch (CardListScreen.unk_1901) {
        case 0:
            CardListQueue.box_moving = 1;
            if (!CardListScreen.scroll[0].unk_0_0 && !CardListScreen.scroll[1].unk_0_0) {
                F_080B0AB8();
                CardListScreen.unk_1902 = 0;
                CardListScreen.unk_1901++;
                F_080B0EB4(0);
            }
            break;
        case 1:
            if (CardListScreen.unk_1902 > 8) {
                CardListScreen.unk_1818_1 = 2;
                CardListQueue.box_moving = 0;
                CardListScreen.unk_1901 = 0;
                CardListScreen.unk_1902 = 0;
                return 1;
            }
            F_080B0EB4(CardListScreen.unk_1902++);
            break;
    }
    return 0;
}
