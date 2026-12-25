#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SaveData.h"

void ClearCardList(void);
void FillListWithUnusedCards(u16 list, u16 categories, u16 stat, u16 op, u16 value);
void LoadCardListScreen(void);

s32 OpenFilteredTrunkList(u16 must_choose, u16 categories, u16 stat, u16 op, u16 value) {
    ClearCardList();
    CardListData.screen = LIST_SCREEN_TRUNK_LIST;
    CardListData.must_choose = must_choose;
    FillListWithUnusedCards(0, categories, stat, op, value);
    CardListData.lists[1].source = CARD_LIST_OTHER;
    CardListScreen.unk_1903_0 = SaveData.player.dorm;
    LoadCardListScreen();
    return 1;
}
