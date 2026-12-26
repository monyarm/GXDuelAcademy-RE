#include "global.h"
#include "game/card_list_tiles.h"
#include "game/gfx.h"

/* draws the box of four menu entries, 3 * `width` pixels an entry */
void DrawDeckPartBox(u16 width) {
    s32 pitch = width * 3;
    s32 x = pitch * 3 + 24;
    s32 y = 64;
    s32 i;

    AddOamEntry(POSITION(pitch * 3 + 48, y), OBJ_8x32, OBJ_TILE(LIST_TILE_BOX_RIGHT, 1, 4));
    for (i = 3; i >= 0; i--) {
        AddOamEntry(POSITION(x, 68), OBJ_16x32, OBJ_TILE(i * 3 + LIST_TILE_BOX_PICTURES, 1, 3));
        AddOamEntry(POSITION(x + 16, 68), OBJ_8x32, OBJ_TILE(i * 3 + LIST_TILE_BOX_PICTURES + 2, 1, 3));
        AddOamEntry(POSITION(x, y), OBJ_16x32, OBJ_TILE(LIST_TILE_BOX_MIDDLE, 1, 4));
        AddOamEntry(POSITION(x + 16, y), OBJ_8x32, OBJ_TILE(LIST_TILE_BOX_MIDDLE, 1, 4));
        x -= pitch;
    }
    AddOamEntry(SCREEN_POSITION(16, y), OBJ_8x32, OBJ_TILE(LIST_TILE_BOX_LEFT, 1, 4));
}
