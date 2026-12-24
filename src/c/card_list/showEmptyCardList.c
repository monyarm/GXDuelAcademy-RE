#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void F_080AF904(struct CardListEntry *entry);
void F_080B986C(void);
void SetCardMotion(u32 motion);

void ShowEmptyCardList(void) {
    struct CardListHalf *list = &CardListData.lists[CardListData.active_list];

    CardListScreen.mode = LIST_MODE_EMPTY;
    CardListScreen.scroll[CardListData.active_list].top = 0;
    CardListScreen.scroll[CardListData.active_list].cursor = 2;
    list->chosen = 0xFFF;
    F_080AF904(NULL);
    F_080B986C();
    SetCardMotion(4);
}
