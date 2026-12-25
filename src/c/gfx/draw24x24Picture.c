#include "global.h"
#include "game/gfx.h"

/* out of four sprites (16x16, 8x16, 16x8, 8x8) */
void Draw24x24Picture(s32 x, s32 y, u16 tile, u16 palette) {
    AddOamEntry(POSITION(x + 5, y + 5), OBJ_16x16, tile + (palette << 12));
    AddOamEntry(POSITION(x + 21, y + 5), OBJ_8x16, tile + (u16)((palette << 12) + 2));
    AddOamEntry(POSITION(x + 5, y + 21), OBJ_16x8, tile + (u16)((palette << 12) + 64));
    AddOamEntry(POSITION(x + 21, y + 21), OBJ_8x8, tile + (u16)((palette << 12) + 66));
}
