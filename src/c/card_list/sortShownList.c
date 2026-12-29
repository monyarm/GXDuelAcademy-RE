#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void SortCardListByKey(u32 list, enum CardListGroup group, u32 key, u32 descending);
void DrawSortIcon(void);
void DrawSecondListPictures(void);
void ShowSecondListNames(void);
void DrawFirstListPictures(void);
void ShowFirstListNames(void);
void DrawChosenCardInfo(struct CardListEntry *entry);
void DrawChosenCardCounts(u32 list, u32 entry);
void LoadChosenCardPicture(struct CardListEntry *entry);
void DrawCardListCursor(void);
void SetCardMotion(enum CardMotion);

void SortShownList(u16 order, u16 descending) {
    struct CardListHalf *list = &CardListData.lists[CardListData.active_list];
    struct CardListEntry *entry;

    SortCardListByKey(CardListData.active_list, list->group, order, descending);
    CardListScreen.scroll[CardListData.active_list].top = 0;
    CardListScreen.scroll[CardListData.active_list].cursor = 0;
    list->chosen = LIST_PLACE(list->groups[list->group][0]);
    list->group_orders[list->group] = order;
    DrawSortIcon();
    entry = &CardListData.lists[CardListData.active_list]
                 .entries[CardListData.lists[CardListData.active_list].chosen];
    if (CardListData.active_list == 1) {
        if (CardListScreen.scroll[1].as_pictures) DrawSecondListPictures();
        else ShowSecondListNames();
    } else {
        if (CardListScreen.scroll[0].as_pictures) DrawFirstListPictures();
        else ShowFirstListNames();
    }
    DrawChosenCardInfo(entry);
    DrawChosenCardCounts(CardListData.active_list, list->chosen);
    LoadChosenCardPicture(entry);
    SetCardMotion(CARD_MOTION_COVER);
    DrawCardListCursor();
}
