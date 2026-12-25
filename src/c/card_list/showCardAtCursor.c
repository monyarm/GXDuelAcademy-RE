#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void DrawChosenCardInfo(struct CardListEntry *entry);
void DrawChosenCardCounts(u32 list, u32 entry);
void LoadChosenCardPicture(struct CardListEntry *entry);
void DrawCardListCursor(void);

/* chooses the entry the cursor is on and shows its card */
void ShowCardAtCursor(void) {
    struct CardListHalf *half = &CardListData.lists[CardListData.active_list];
    struct CardListEntry *entry;

    half->chosen = half->groups[half->group][CardListScreen.scroll[CardListData.active_list].top +
                                             CardListScreen.scroll[CardListData.active_list].cursor] &
                   0xFFF;
    entry = &CardListData.lists[CardListData.active_list]
                 .entries[CardListData.lists[CardListData.active_list].chosen];
    DrawChosenCardInfo(entry);
    DrawChosenCardCounts(CardListData.active_list, half->chosen);
    LoadChosenCardPicture(entry);
    DrawCardListCursor();
}
