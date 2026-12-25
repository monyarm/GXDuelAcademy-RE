#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/Tutorial.h"

void ClearCardList(void);
void FastClearMemory(void *dst, u32 size);
void FillListWithTutorialCards(u32 half, u32 deck);
void CountListedCards(void);
void LoadCardListScreen(void);

u32 OpenTutorialDeckList(u16 script) {
    ClearCardList();
    FastClearMemory(&Tutorial, sizeof Tutorial);
    Tutorial.script = script;
    CardListData.tutorial = 1;
    CardListData.screen = LIST_SCREEN_DECK_EDITOR;
    FillListWithTutorialCards(0, 0);
    FillListWithTutorialCards(1, CardListData.deck);
    CardListData.active_list = 0;
    CardListScreen.view = LIST_VIEW_BOTH;
    CountListedCards();
    LoadCardListScreen();
    return 1;
}
