#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SaveData.h"
#include "game/trunk_filter.h"

void ClearCardList(void);
void LoadCardListScreen(void);

s32 OpenFilteredTrunkList(u16 must_choose, TrunkFilterKind16 kinds, CardStat16 stat, Comparison16 op,
                          u16 value) {
    ClearCardList();
    CardListData.screen = LIST_SCREEN_TRUNK_LIST;
    CardListData.must_choose = must_choose;
    FillListWithUnusedCards(0, kinds, stat, op, value);
    CardListData.lists[1].source = CARD_LIST_OTHER;
    CardListScreen.dorm = SaveData.player.dorm;
    LoadCardListScreen();
    return 1;
}
