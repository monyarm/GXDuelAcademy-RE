#include "global.h"
#include "game/card_list_tiles.h"
#include "game/gfx.h"
#include "structs/CardListScreen.h"

void DrawListBoxCursor(s32 y, s32 x);
void DrawNameBubble(u32, u32 entry, u32 position);

void DrawSortKeyBox(void) {
    u16 y = 68;

    DrawNameBubble(2, CardListScreen.box_choice, POSITION(CardListScreen.box_choice * 24 + 36, 48));
    DrawListBoxCursor(CardListScreen.box_choice * 24 + 23, 67);
    AddOamEntry(SCREEN_POSITION(24, y), OBJ_64x32, OBJ_TILE(LIST_TILE_BOX_PICTURES, 1, 3));
    AddOamEntry(SCREEN_POSITION(88, y), OBJ_32x32, OBJ_TILE(LIST_TILE_BOX_PICTURES + 8, 1, 3));
    y = 64;
    AddOamEntry(SCREEN_POSITION(16, y), OBJ_8x32, OBJ_TILE(LIST_TILE_BOX_LEFT, 1, 4));
    AddOamEntry(SCREEN_POSITION(24, y), OBJ_64x32, OBJ_TILE(LIST_TILE_BOX_MIDDLE, 1, 4));
    AddOamEntry(SCREEN_POSITION(88, y), OBJ_32x32, OBJ_TILE(LIST_TILE_BOX_MIDDLE, 1, 4));
    AddOamEntry(SCREEN_POSITION(120, y), OBJ_8x32, OBJ_TILE(LIST_TILE_BOX_RIGHT, 1, 4));
}
