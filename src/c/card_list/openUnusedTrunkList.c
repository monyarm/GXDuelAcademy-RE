#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SaveData.h"

void ClearCardList(void);
void LoadUnusedTrunkIntoList(u16 list);
void LoadCardListScreen(void);
void ShowCardListMessage(u16 text);

s32 OpenUnusedTrunkList(u16 a) {
    ClearCardList();
    CardListData.screen = LIST_SCREEN_TRUNK_LIST;
    CardListData.unk_E188_2 = a;
    LoadUnusedTrunkIntoList(0);
    CardListData.lists[1].source = CARD_LIST_OTHER;
    CardListScreen.unk_1903_0 = SaveData.player.dorm;
    LoadCardListScreen();
    if (a != 0) ShowCardListMessage(LIST_MESSAGE_SELECT_ANTE);
    return 1;
}
