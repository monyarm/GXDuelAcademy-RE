#include "global.h"
#include "game/gfx.h"
#include "game/card_list.h"
#include "game/card_list_tiles.h"

void DrawDeckRowCursor(u16 row) {
    if (!CardListQueue.dialog_open) {
        AddOamEntry(POSITION(0, row * 16 + 32), OBJ_32x16, OBJ_TILE(LIST_TILE_CURSOR_BAR, 1, 1));
        AddOamEntry(POSITION(32, row * 16 + 32), OBJ_32x16, OBJ_TILE(LIST_TILE_CURSOR_BAR + 1, 1, 1));
        AddOamEntry(POSITION(64, row * 16 + 32), OBJ_16x16, OBJ_TILE(LIST_TILE_CURSOR_BAR_RIGHT, 1, 1));
    }
}
