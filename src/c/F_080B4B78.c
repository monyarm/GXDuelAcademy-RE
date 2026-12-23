#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void F_080B9D58(u16 message);
u32 GetCardListCard(u16 list, s32 index);
void PushCardListCommand(u32, u32, u32, u32);

s32 F_080B4B78(void) {
    u32 box = CardListScreen.unk_1818_1;

    if (box == 0) {
        if (CardListScreen.unk_180C_10) {
            CardListScreen.unk_180C_10 = 0;
            CardListScreen.unk_180C_9 = 0;
            CardListScreen.unk_180C_18 = 0;
            CardListScreen.unk_180C_11 = 0;
            switch (CardListData.unk_E188_11) {
                case 1:
                    if (CardListData.deck == 7) {
                        F_080B9D58(0);
                        return 1;
                    }
                case 3:
                    PushCardListCommand(
                        24,
                        GetCardListCard(CardListData.unk_E188_15,
                                        CardListData.unk_0[CardListData.unk_E188_15].unk_70C0_0),
                        0, 0);
                    break;
            }
        }
        return 1;
    }
    return 0;
}
