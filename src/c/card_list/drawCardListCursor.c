#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

u32 GetCardListCard(u32 list, u32 index);
void DrawDeckListTabs(void);
void DrawDeckCursor(u32);
void CopyCardListMaps(void);

#define ROWS    10
#define COLUMNS 30
#define DARK    2 /* the tile that covers all but the cursor */

/* the whole width of the list */
#define FRAME_ROW()                                                   \
    top = CardListScreen.scroll[CardListData.active_list].cursor * 2; \
    bottom = top + 1;                                                 \
    if (CardListScreen.view == LIST_VIEW_BOTH) {                      \
        if (CardListData.active_list == 0) {                          \
            left = 0;                                                 \
            right = 14;                                               \
        } else {                                                      \
            left = 15;                                                \
            right = COLUMNS - 1;                                      \
        }                                                             \
    } else {                                                          \
        left = 0;                                                     \
        right = COLUMNS - 1;                                          \
    }

void DrawCardListCursor(void) {
    u16 *map = CardListScreen.bg_maps[2][0];
    s32 row, column;
    u16 left, right, top, bottom;
    s32 gap; /* the column between two lists */

    REG_BLDCNT = BLDCNT_STD | BLDCNT_TOP(BLDCNT_BG0) | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
    REG_BLDALPHA = BLDALPHA_BUILD(6, 10);
    DrawDeckListTabs();
    map += 4 * 32;
    switch (CardListScreen.mode) {
        case LIST_MODE_DECKS:
        case LIST_MODE_NAME_DECK:
            DrawDeckCursor(1);
            return;
        default:
            for (row = 0; row < ROWS; row++) {
                for (column = 0; column < COLUMNS; column++) *map++ = DARK;
                map += 32 - COLUMNS;
            }
            break;
        case LIST_MODE_CARDS:
        case LIST_MODE_MENU:
        case LIST_MODE_EMPTY:
            gap = CardListScreen.view == LIST_VIEW_BOTH && CardListData.active_list == 0 ? 14 : 29;
            if (GetCardListCard(CardListData.active_list,
                                CardListData.lists[CardListData.active_list].chosen) == 0) {
                FRAME_ROW()
            } else if (CardListScreen.scroll[CardListData.active_list].as_pictures) {
                u16 at = CardListScreen.scroll[CardListData.active_list].cursor % CARDS_IN_ROW(7, 9, 14, );
                u16 line = CardListScreen.scroll[CardListData.active_list].cursor / CARDS_IN_ROW(7, 9, 14, );

                top = line * 2;
                bottom = 1;
                bottom |= top;
                if (CardListScreen.view == LIST_VIEW_BOTH) {
                    if (CardListData.active_list == 0) left = at * 2;
                    else left = at * 2 + 15;
                } else left = at * 2 + 1;
                right = left + 1;
            } else {
                FRAME_ROW()
            }
            for (row = 0; row < ROWS; row++) {
                for (column = 0; column < COLUMNS; column++) {
                    if (gap == column) *map = 0;
                    else if (left <= column && column <= right && top <= row && row <= bottom) *map = 0;
                    else *map = DARK;
                    map++;
                }
                map += 32 - COLUMNS;
            }
            break;
    }
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}
