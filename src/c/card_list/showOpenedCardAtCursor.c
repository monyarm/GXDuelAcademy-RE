#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void DrawChosenCardInfo(struct CardListEntry *entry);
void DrawCountOfRow(u16 row);
void LoadChosenCardPicture(struct CardListEntry *entry);
void DarkenOtherRows(void);

void ShowOpenedCardAtCursor(void) {
    struct CardListHalf *list = &CardListData.lists[CardListData.active_list];
    struct CardListEntry *entry;

    list->chosen = list->groups[list->group][CardListScreen.scroll[CardListData.active_list].top +
                                             CardListScreen.scroll[CardListData.active_list].cursor] &
                   0xFFF;
    entry = &CardListData.lists[0].entries[CardListData.lists[0].chosen];
    DrawChosenCardInfo(entry);
    DrawCountOfRow(list->chosen);
    LoadChosenCardPicture(entry);
    DarkenOtherRows();
}
