#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SaveData.h"

void ClearCardList(void);
void F_080AB400(u16 list, u16 deck);
void FillListWithSavedSideDeck(u16 list, u16 deck);
void F_080ABE58(void);
void LoadCardListScreen(void);

s32 OpenSideDeckEditor(void) {
    ClearCardList();
    CardListData.screen = LIST_SCREEN_SIDE_DECK_EDITOR;
    CardListData.deck = SAVE_DECK;
    F_080AB400(0, CardListData.deck);
    FillListWithSavedSideDeck(1, CardListData.deck);
    CardListScreen.unk_1903_0 = SaveData.player.dorm;
    CardListData.active_list = 0;
    CardListScreen.view = LIST_VIEW_BOTH;
    F_080ABE58();
    CardListData.unk_E198 = CardListData.unk_E194;
    CardListData.unk_E19A = CardListData.unk_E195;
    LoadCardListScreen();
    return 1;
}
