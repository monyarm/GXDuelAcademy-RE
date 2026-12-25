#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"

void StartOpenedCardList(void);
void SetCardMotion(u32);
void ShowOpenedCardAtCursor(void);

void F_080D2B94(void) {
    if (CardListData.lists[0].group_counts[CardListData.lists[0].group] == 0) StartOpenedCardList();
    else {
        PackOpening.unk_17A4_9 = 0;
        SetCardMotion(CARD_MOTION_ENTER);
        ShowOpenedCardAtCursor();
    }
}
