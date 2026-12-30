#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"

void StartOpenedCardList(void);
void SetCardMotion(enum CardMotion);
void ShowOpenedCardAtCursor(void);

void ShowOpenedCard(void) {
    if (CardListData.lists[0].group_counts[CardListData.lists[0].group] == 0) StartOpenedCardList();
    else {
        PackOpening.mode = LIST_MODE_CARDS;
        SetCardMotion(CARD_MOTION_ENTER);
        ShowOpenedCardAtCursor();
    }
}
