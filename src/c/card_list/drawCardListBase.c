#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

void SetCardListHighlightPalette(u16 on);
void PulsePaletteColor(u32, u32, u32);
void DrawChosenColumnBox(u32);
void DrawColumnCounts(void);
void DrawDeckCounts(void);
void DrawCardListGroupIcon(void);
void AnimateChosenCard(void);
void DrawListScrollBar(void);
void DrawDeckRowCursor(u16 row);
void DrawCursorBar(u16 rows);
void DrawListCursor(u16 index);
u32 GetCardListCard(u32 list, u32 entry);

/* what every step of the card list has, then the cursor over the entry, a tab or a deck's name */
void DrawCardListBase(void) {
    s32 cursor_shown;

    SetCardListHighlightPalette(SysState.vblank_count / 16);
    PulsePaletteColor(1, 10, SysState.vblank_count / 4);
    if (!CardListScreen.no_groups) DrawChosenColumnBox(CardListScreen.mode == LIST_MODE_GROUPS ? 1 : 0);
    DrawColumnCounts();
    DrawDeckCounts();
    DrawCardListGroupIcon();
    AnimateChosenCard();
    DrawListScrollBar();
    cursor_shown = 0;
    switch (CardListScreen.mode) {
        case LIST_MODE_CARDS:
        case LIST_MODE_MENU:
        case LIST_MODE_SORT_BOX:
        case LIST_MODE_DECK_PARTS:
            if (CardListScreen.deck_list_shown) {
                DrawDeckRowCursor(CardListScreen.deck);
                break;
            }
            if (!GetCardListCard(CardListData.active_list,
                                 CardListData.lists[CardListData.active_list].chosen)) {
                DrawCursorBar(2);
                break;
            }
            if (!CardListScreen.text_box_shown) cursor_shown = 1;
            break;
        case LIST_MODE_EMPTY:
            DrawCursorBar(2);
            break;
    }
    if (cursor_shown) {
        switch (CardListScreen.scroll[CardListData.active_list].as_pictures) {
            case 0:
                DrawCursorBar(CardListScreen.scroll[CardListData.active_list].cursor);
                break;
            case 1:
                DrawListCursor(CardListScreen.scroll[CardListData.active_list].cursor);
                break;
        }
    }
}
