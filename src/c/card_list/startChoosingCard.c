#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void ShowEmptyCardList(void);
void SetCardMotion(enum CardMotion motion);
void ShowCardAtCursor(void);

void StartChoosingCard(void) {
    if (CardListScreen.deck_list_shown) {
        CardListScreen.mode = LIST_MODE_DECKS;
    } else if (CardListData.lists[CardListData.active_list]
                   .group_counts[CardListData.lists[CardListData.active_list].group] == 0) {
        ShowEmptyCardList();
    } else {
        CardListScreen.mode = LIST_MODE_CARDS;
        SetCardMotion(CARD_MOTION_ENTER);
        ShowCardAtCursor();
    }
}
