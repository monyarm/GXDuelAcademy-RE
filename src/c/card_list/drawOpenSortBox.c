#include "global.h"
#include "game/card_list_tiles.h"
#include "game/gfx.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void DrawSortOrderCursor(s32 x, s32 y);
void DrawNameBubble(u32, u32 entry, u32 position);

/* with the name of the chosen order above it */
void DrawOpenSortBox(void) {
    u16 column = 0;
    s32 i;
    s32 top = 72;

    for (i = 0; i < SORT_ORDERS; i++) {
        s32 shown = HAS_BIT(CardListData.sort_order_mask, i);

        if (shown) {
            if (i == CardListScreen.box_choice) {
                DrawSortOrderCursor(column * 16 + 23, top - 1);
                DrawNameBubble(3, CardListScreen.box_choice, SCREEN_POSITION(column * 16 + 32, 48));
            }
            AddOamEntry(POSITION(column * 16 + 24, top), OBJ_16x16, OBJ_TILE(column * 2 + 160, 1, 2));
            AddOamEntry(POSITION(column * 16 + 24, top - 8), OBJ_16x32, OBJ_TILE(LIST_TILE_BOX_MIDDLE, 1, 4));
            column++;
        }
    }
    AddOamEntry(SCREEN_POSITION(16, top - 8), OBJ_8x32, OBJ_TILE(LIST_TILE_BOX_LEFT, 1, 4));
    AddOamEntry(POSITION(column * 16 + 24, top - 8), OBJ_8x32, OBJ_TILE(LIST_TILE_BOX_RIGHT, 1, 4));
}
