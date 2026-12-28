#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void DrawChosenColumnName(void);
void DrawListMenu(void);
void DrawSortKeyBox(void);
void DrawOpenSortBox(void);
void DrawListScrollPointer(u32 entry, u32 count);
void DrawDeckRowCursor(u16 row);
void DrawPopupSprites(void);
void DrawCardListBase(void);

/* those of the open box or the scroll bar, then the cursor */
void DrawCardListSprites(void) {
    switch (CardListScreen.mode) {
        case LIST_MODE_GROUPS:
            DrawChosenColumnName();
            break;
        case LIST_MODE_MENU:
            DrawListMenu();
            break;
        case LIST_MODE_DECK_PARTS:
            DrawSortKeyBox();
            break;
        case LIST_MODE_SORT_BOX:
            DrawOpenSortBox();
            break;
        case LIST_MODE_SCROLL_BAR:
            DrawListScrollPointer(CardListScreen.scroll_bar_entry,
                                  CardListData.lists[CardListData.active_list]
                                      .group_counts[CardListData.lists[CardListData.active_list].group]);
            break;
        case LIST_MODE_DECKS:
        case LIST_MODE_ERASE_DECK:
        case 14:
            DrawDeckRowCursor(CardListScreen.deck);
            break;
        case LIST_MODE_DESCRIPTION:
            if (CardListScreen.popup_shown) DrawPopupSprites();
            break;
    }
    DrawCardListBase();
}
