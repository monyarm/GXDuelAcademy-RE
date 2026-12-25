#include "global.h"
#include "game/card_list_tiles.h"
#include "game/gfx.h"

/* above and below the cursor's row, while the list goes on there; the Japanese arrows are narrower */
void DrawListScrollArrows(u16 top, u16 row, u16 count) {
    s32 line = row * 2 + 4;
    s32 y = line * 8;
    s32 entry = top + row;

    if (entry > 0) {
        AddOamEntry(POSITION(112, y - 8), OBJ_16x8, OBJ_TILE(LIST_TILE_ARROW_UP, 1, 1));
        if (!REGION_JP) AddOamEntry(POSITION(128, y - 8), OBJ_32x8, OBJ_TILE(LIST_TILE_ARROW_UP + 2, 1, 1));
    }
    if (entry < count - 1) {
        AddOamEntry(POSITION(112, y + 16), OBJ_16x8, OBJ_TILE(LIST_TILE_ARROW_DOWN, 1, 1));
        if (!REGION_JP)
            AddOamEntry(POSITION(128, y + 16), OBJ_32x8, OBJ_TILE(LIST_TILE_ARROW_DOWN + 2, 1, 1));
    }
}
