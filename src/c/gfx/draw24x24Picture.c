#include "global.h"
#include "game/gfx.h"

/* draws a 24x24 picture out of four sprites (16x16, 8x16, 16x8, 8x8) */
void Draw24x24Picture(s32 x, s32 y, u16 tile, u16 palette) {
    AddOamEntry(x + 5 | (y + 5) << 16, OBJ_16x16, tile + (palette << 12));
    AddOamEntry(x + 21 | (y + 5) << 16, OBJ_8x16, tile + (u16)((palette << 12) + 2));
    AddOamEntry(x + 5 | (y + 21) << 16, OBJ_16x8, tile + (u16)((palette << 12) + 64));
    AddOamEntry(x + 21 | (y + 21) << 16, OBJ_8x8, tile + (u16)((palette << 12) + 66));
}
