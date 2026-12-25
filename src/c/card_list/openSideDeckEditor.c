#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SaveData.h"

void ClearCardList(void);
void FillListWithSavedDeck(u16 list, u16 deck);
void FillListWithSavedSideDeck(u16 list, u16 deck);
void CountListedCards(void);
void LoadCardListScreen(void);

s32 OpenSideDeckEditor(void) {
    ClearCardList();
    CardListData.screen = LIST_SCREEN_SIDE_DECK_EDITOR;
    CardListData.deck = SAVE_DECK;
    FillListWithSavedDeck(0, CardListData.deck);
    FillListWithSavedSideDeck(1, CardListData.deck);
    CardListScreen.unk_1903_0 = SaveData.player.dorm;
    CardListData.active_list = 0;
    CardListScreen.view = LIST_VIEW_BOTH;
    CountListedCards();
    CardListData.main_count_before = CardListData.main_count;
    CardListData.side_count_before = CardListData.side_count;
    LoadCardListScreen();
    return 1;
}
