#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void DrawChosenCardInfo(struct CardListEntry *entry);
void DrawCardListCursor(void);
void SetCardMotion(enum CardMotion motion);

void ShowEmptyCardList(void) {
    struct CardListHalf *list = &CardListData.lists[CardListData.active_list];

    CardListScreen.mode = LIST_MODE_EMPTY;
    CardListScreen.scroll[CardListData.active_list].top = 0;
    CardListScreen.scroll[CardListData.active_list].cursor = 2;
    list->chosen = NO_LIST_ENTRY;
    DrawChosenCardInfo(NULL);
    DrawCardListCursor();
    SetCardMotion(CARD_MOTION_LEAVE);
}
