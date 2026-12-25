#include "global.h"
#include "game/card_list_tiles.h"
#include "game/gfx.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

/* draws the cursor on card `index` of the list, 7 cards in a row when two lists are shown, else 14 */
void DrawListCursor(u16 index) {
    u32 x, y;

    if (CardListScreen.view == LIST_VIEW_BOTH) {
        x = (u16)(index % 7u) * 16;
        y = (u16)(index / 7u) * 16 + 32;
        if (CardListData.active_list == 1) x += 120;
    } else {
        x = (u16)(index % 14u) * 16 + 8;
        y = (u16)(index / 14u) * 16 + 32;
    }
    AddOamEntry(POSITION(x, y), OBJ_8x16, OBJ_TILE(LIST_TILE_CURSOR_BAR, 2, 1));
    AddOamEntry(POSITION(x + 8, y), OBJ_8x16, OBJ_TILE(LIST_TILE_CURSOR_BAR_RIGHT + 1, 2, 1));
}
