#include "global.h"
#include "game/gfx.h"
#include "game/card_list.h"
#include "game/card_list_tiles.h"

void F_080AC0F4(u16 row) {
    if (!CardListQueue.dialog_open) {
        AddOamEntry((row << 20) + (128 << 14), OBJ_32x16, 187 << 5);
        AddOamEntry(32 | (row << 20) + (128 << 14), OBJ_32x16, OBJ_TILE(LIST_TILE_CURSOR_BAR + 1, 1, 1));
        AddOamEntry((row << 20) + (128 << 14) | 64, OBJ_16x16, OBJ_TILE(LIST_TILE_CURSOR_BAR_RIGHT, 1, 1));
    }
}
