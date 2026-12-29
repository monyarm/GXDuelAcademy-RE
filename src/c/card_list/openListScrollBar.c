#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

u16 GetCardListCard(u32 list, u32 entry);
void DrawScrollBarCardName(u16 card);
void SetCardMotion(enum CardMotion motion);

void OpenListScrollBar(void) {
    DrawScrollBarCardName(
        GetCardListCard(CardListData.active_list, CardListData.lists[CardListData.active_list].chosen));
    SetCardMotion(CARD_MOTION_LEAVE);
    CardListScreen.name_scrolls = 0;
    CardListScreen.scroll_bar_entry = CardListScreen.scroll[CardListData.active_list].top +
                                      CardListScreen.scroll[CardListData.active_list].cursor;
    CardListScreen.mode = LIST_MODE_SCROLL_BAR;
}
