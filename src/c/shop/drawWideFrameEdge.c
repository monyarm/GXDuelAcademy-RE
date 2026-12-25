#include "global.h"
#include "game/gfx.h"

void AddFlippedOamEntry(u32 position, u16 shape, u16 tile, u16 flip);

/* draws a frame's edge 112 pixels wide in a line */
void DrawWideFrameEdge(s32 y) {
    AddOamEntry(POSITION(0, y), OBJ_32x8, OBJ_TILE(0x40, 0, 8));
    AddOamEntry(POSITION(32, y), OBJ_32x8, OBJ_TILE(0x41, 0, 8));
    AddOamEntry(POSITION(64, y), OBJ_32x8, OBJ_TILE(0x41, 0, 8));
    AddFlippedOamEntry(POSITION(96, y), OBJ_16x8, OBJ_TILE(0x40, 0, 8), OBJ_ATTR1_HFLIP);
}
