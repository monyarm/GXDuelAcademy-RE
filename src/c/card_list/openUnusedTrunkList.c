#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SaveData.h"

void ClearCardList(void);
void LoadUnusedTrunkIntoList(u16 list);
void F_080BA09C(void);
void F_080B9D58(u16 text);

s32 OpenUnusedTrunkList(u16 a) {
    ClearCardList();
    CardListData.unk_E188_11 = 4;
    CardListData.unk_E188_2 = a;
    LoadUnusedTrunkIntoList(0);
    CardListData.unk_0[1].unk_70BC_0 = 5;
    CardListScreen.unk_1903_0 = SaveData.player.dorm;
    F_080BA09C();
    if (a != 0) F_080B9D58(7);
    return 1;
}
