#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SaveData.h"

void ClearCardList(void);
void LoadUnusedTrunkIntoList(u16 list);
void LoadCardListScreen(void);
void ShowCardListMessage(enum CardListMessage text);

s32 OpenUnusedTrunkList(u16 must_choose) {
    ClearCardList();
    CardListData.screen = LIST_SCREEN_TRUNK_LIST;
    CardListData.must_choose = must_choose;
    LoadUnusedTrunkIntoList(0);
    CardListData.lists[1].source = CARD_LIST_OTHER;
    CardListScreen.dorm = SaveData.player.dorm;
    LoadCardListScreen();
    if (must_choose != 0) ShowCardListMessage(LIST_MESSAGE_SELECT_ANTE);
    return 1;
}
