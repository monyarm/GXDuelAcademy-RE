#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void F_080AF904(struct CardListEntry *entry);
void F_080AFE70(u32 list, u32 entry);
void CardDisplayRenderer(struct CardListEntry *entry);
void F_080B986C(void);

/* chooses the entry the cursor is on and shows its card */
void ShowCardAtCursor(void) {
    struct CardListHalf *half = &CardListData.lists[CardListData.active_list];
    struct CardListEntry *entry;

    half->chosen = half->groups[half->group][CardListScreen.scroll[CardListData.active_list].top +
                                             CardListScreen.scroll[CardListData.active_list].cursor] &
                   0xFFF;
    entry = &CardListData.lists[CardListData.active_list]
                 .entries[CardListData.lists[CardListData.active_list].chosen];
    F_080AF904(entry);
    F_080AFE70(CardListData.active_list, half->chosen);
    CardDisplayRenderer(entry);
    F_080B986C();
}
