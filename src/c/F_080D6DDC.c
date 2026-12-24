#include "global.h"
#include "game/gfx.h"

void F_080E347C(u32 position, u16 shape, u16 tile, u16 flip);

/* draws a frame's edge 112 pixels wide in a line */
void F_080D6DDC(s32 y) {
    AddOamEntry(0 | y << 16, OBJ_32x8, OBJ_TILE(0x40, 0, 8));
    AddOamEntry(32 | y << 16, OBJ_32x8, OBJ_TILE(0x41, 0, 8));
    AddOamEntry(64 | y << 16, OBJ_32x8, OBJ_TILE(0x41, 0, 8));
    F_080E347C(96 | y << 16, OBJ_16x8, OBJ_TILE(0x40, 0, 8), OBJ_ATTR1_HFLIP);
}
