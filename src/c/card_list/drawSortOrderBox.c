#include "global.h"
#include "game/card_list_tiles.h"
#include "game/gfx.h"
#include "structs/CardListData.h"

/* 2 * `width` pixels an entry */
void DrawSortOrderBox(u16 width) {
    s32 pitch = width * 2;
    s32 y = 72;
    u16 count = 0;
    s32 i, x;
    u16 place;

    for (i = 0; i < SORT_ORDERS; i++)
        if (HAS_BIT(CardListData.sort_order_mask, i)) count++;
    x = pitch * (count - 1) + 24;
    AddOamEntry(POSITION(x + 16, y - 8), OBJ_8x32, OBJ_TILE(LIST_TILE_BOX_RIGHT, 1, 4));
    place = count - 1;
    for (i = 11; i >= 0; i--) {
        if (HAS_BIT(CardListData.sort_order_mask, i)) {
            AddOamEntry(POSITION(x, y), OBJ_16x16, OBJ_TILE(place * 2 + 160, 1, 3));
            AddOamEntry(POSITION(x, y - 8), OBJ_16x32, OBJ_TILE(LIST_TILE_BOX_MIDDLE, 1, 4));
            x -= pitch;
            place--;
        }
    }
    AddOamEntry(POSITION(16, y - 8), OBJ_8x32, OBJ_TILE(LIST_TILE_BOX_LEFT, 1, 4));
}
