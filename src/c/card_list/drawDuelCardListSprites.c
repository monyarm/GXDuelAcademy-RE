#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"
#include "structs/Duelist.h"

void DrawChosenColumnName(void);
void DrawListMenu(void);
void DrawOpenSortBox(void);
void DrawListScrollPointer(u32 entry, u32 count);
void DrawPopupSprites(void);
void DrawListScrollArrows(u32 top, u32 cursor, u16 count);
void DrawTurnTimer(u16 seconds);
void DrawCardListBase(void);

/* by what the list is doing */
void DrawDuelCardListSprites(void) {
    switch (CardListScreen.mode) {
        case LIST_MODE_GROUPS:
            DrawChosenColumnName();
            break;
        case LIST_MODE_MENU:
            DrawListMenu();
            break;
        case LIST_MODE_SORT_BOX:
            DrawOpenSortBox();
            break;
        case LIST_MODE_SCROLL_BAR:
            DrawListScrollPointer(CardListScreen.scroll_bar_entry,
                                  CardListData.lists[CardListData.active_list]
                                      .group_counts[CardListData.lists[CardListData.active_list].group]);
            break;
        case LIST_MODE_DESCRIPTION:
            if (CardListScreen.popup_shown) DrawPopupSprites();
            break;
    }
    /* asked twice: once, old_agbcc shifts the field out instead of masking it */
    if (CardListParams.purpose == LIST_PUT_IN_ORDER && CardListParams.purpose == LIST_PUT_IN_ORDER) {
        switch (CardListScreen.mode) {
            case LIST_MODE_CARDS:
            case LIST_MODE_MENU:
            case LIST_MODE_SORT_BOX:
            case LIST_MODE_DECK_PARTS:
                if (!CardListScreen.text_box_shown) {
                    DrawListScrollArrows(CardListScreen.scroll[0].top, CardListScreen.scroll[0].cursor,
                                         CardListData.lists[0].count);
                }
                break;
        }
    }
    DrawTurnTimer(Duelist[0].timer);
    DrawCardListBase();
}
