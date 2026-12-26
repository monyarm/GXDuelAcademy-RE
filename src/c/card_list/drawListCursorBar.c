#include "global.h"
#include "game/card_list_tiles.h"
#include "game/gfx.h"

void DrawListCursorBar(u16 row) {
    s32 line = row * 2 + 4;
    s32 y = line * 8;
    s32 i;

    AddOamEntry(SCREEN_POSITION(0, y), OBJ_32x16, OBJ_TILE(LIST_TILE_CURSOR_BAR, 2, 1));
    for (i = 0; i < 6; i++)
        AddOamEntry(POSITION((i + 1) * 32, y), OBJ_32x16, OBJ_TILE(LIST_TILE_CURSOR_BAR + 1, 2, 1));
    AddOamEntry(POSITION((i + 1) * 32, y), OBJ_8x16, OBJ_TILE(LIST_TILE_CURSOR_BAR_RIGHT + 1, 2, 1));
}
