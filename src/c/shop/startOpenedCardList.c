#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"

void DrawChosenCardInfo(u32);
void SetCardMotion(enum CardMotion);
void DarkenOtherRows(void);

void StartOpenedCardList(void) {
    struct CardListData *list = &CardListData;

    PackOpening.mode = LIST_MODE_EMPTY;
    CardListScreen.scroll[list->active_list].top = 0;
    CardListScreen.scroll[list->active_list].cursor = 2;
    list->lists[0].chosen = NO_LIST_ENTRY;
    DrawChosenCardInfo(0);
    SetCardMotion(CARD_MOTION_LEAVE);
    DarkenOtherRows();
}
