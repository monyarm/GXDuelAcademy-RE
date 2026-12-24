#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SaveData.h"

void F_080B01AC(void);
void FillListWithUnusedCards(u16 list, u16 b, u16 c, u16 d, u16 e);
void F_080BA09C(void);

s32 F_080B03B8(u16 a, u16 b, u16 c, u16 d, u16 e) {
    F_080B01AC();
    CardListData.unk_E188_11 = 4;
    CardListData.unk_E188_2 = a;
    FillListWithUnusedCards(0, b, c, d, e);
    CardListData.unk_0[1].unk_70BC_0 = 5;
    CardListScreen.unk_1903_0 = SaveData.player.dorm;
    F_080BA09C();
    return 1;
}
