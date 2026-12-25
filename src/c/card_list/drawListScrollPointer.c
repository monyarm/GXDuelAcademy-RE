#include "global.h"
#include "game/card_list_tiles.h"
#include "game/gfx.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

/* at row `row` of `rows`, with the letters beside it */
void DrawListScrollPointer(u16 row, u16 rows) {
    s32 x;
    u16 y = row * 76 / rows;

    y += 29;
    y += 76 / (rows * 2);
    x = CardListScreen.view == LIST_VIEW_BOTH && CardListData.active_list == 0 ? 110 : 230;
    AddOamEntry(POSITION(x - 38, y), OBJ_32x8, OBJ_TILE(LIST_TILE_CARD_NAME, 1, 0));
    AddOamEntry(POSITION(x - 38, y + 8), OBJ_32x8, OBJ_TILE(LIST_TILE_CARD_NAME + 4, 1, 0));
    AddOamEntry(POSITION(x - 2, y + 4), OBJ_8x8, OBJ_TILE(LIST_TILE_CARD_NAME_TIP, 1, 4));
    AddOamEntry(POSITION(x - 40, y), OBJ_32x16, OBJ_TILE(LIST_TILE_CARD_NAME_BAR, 1, 4));
    AddOamEntry(POSITION(x - 8, y), OBJ_8x16, OBJ_TILE(LIST_TILE_CARD_NAME_BAR + 4, 1, 4));
}
