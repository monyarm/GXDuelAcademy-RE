#include "global.h"
#include "game/gfx.h"

/* a bar over the whole width with a sheet of 256 x 16 pixels on it */
void DrawChainBanner(u32 y) {
    s32 i;

    for (i = 0; i < 8; i++) {
        AddOamEntry(POSITION(i * 32, y + 496), OBJ_32x16, OBJ_TILE(i * 4 + 0x200, 0, 7));
        AddOamEntry(POSITION(i * 32, y + 496), OBJ_32x16, OBJ_TILE(0x1C0, 0, 10));
    }
}
