#include "global.h"
#include "game/gfx.h"

/* draws the box of four menu entries, 3 * `width` pixels an entry */
void DrawDeckPartBox(u16 width) {
    s32 pitch = width * 3;
    s32 x = pitch * 3 + 24;
    s32 y = 64;
    s32 i;

    AddOamEntry(POSITION(pitch * 3 + 48, y), OBJ_8x32, OBJ_TILE(0x2B, 1, 4));
    for (i = 3; i >= 0; i--) {
        AddOamEntry(POSITION(x, 68), OBJ_16x32, OBJ_TILE(i * 3 + 160, 1, 3));
        AddOamEntry(POSITION(x + 16, 68), OBJ_8x32, OBJ_TILE(i * 3 + 162, 1, 3));
        AddOamEntry(POSITION(x, y), OBJ_16x32, OBJ_TILE(0x21, 1, 4));
        AddOamEntry(POSITION(x + 16, y), OBJ_8x32, OBJ_TILE(0x21, 1, 4));
        x -= pitch;
    }
    AddOamEntry(y << 16 | 16, OBJ_8x32, OBJ_TILE(0x20, 1, 4));
}
