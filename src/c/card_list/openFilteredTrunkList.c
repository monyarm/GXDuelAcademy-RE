#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SaveData.h"

void ClearCardList(void);
void FillListWithUnusedCards(u16 list, u16 b, u16 c, u16 d, u16 e);
void LoadCardListScreen(void);

s32 OpenFilteredTrunkList(u16 a, u16 b, u16 c, u16 d, u16 e) {
    ClearCardList();
    CardListData.screen = LIST_SCREEN_TRUNK_LIST;
    CardListData.unk_E188_2 = a;
    FillListWithUnusedCards(0, b, c, d, e);
    CardListData.lists[1].source = CARD_LIST_OTHER;
    CardListScreen.unk_1903_0 = SaveData.player.dorm;
    LoadCardListScreen();
    return 1;
}
