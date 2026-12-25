#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SaveData.h"

void ClearCardList(void);
void LoadTrunkIntoList(u16 list);
void FillListWithEditedDeck(u16 list, u16 deck);
void CountListedCards(void);
void LoadCardListScreen(void);

s32 OpenDeckEditor(u16 limits_checked) {
    ClearCardList();
    CardListData.deck = SAVE_DECK;
    CardListData.screen = LIST_SCREEN_DECK_EDITOR;
    LoadTrunkIntoList(0);
    FillListWithEditedDeck(1, CardListData.deck);
    CardListData.limits_checked = limits_checked;
    CardListScreen.unk_1903_0 = SaveData.player.dorm;
    CardListData.active_list = 0;
    CardListScreen.view = LIST_VIEW_BOTH;
    CountListedCards();
    LoadCardListScreen();
    return 1;
}
