#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"

/* the panel behind a schedule, 88 x 48 pixels; it has four frames, two beside each other in the tiles */
void DrawPdaSchedulePanels(void) {
    u16 frame = SysState.vblank_count / 16 & 3;
    u16 tile = (frame & 1) * 11 + (frame >> 1) * 6 * 32 + 512;
    s32 left = 16;
    s32 y = 42;
    s32 middle, right;

    AddOamEntry(POSITION(left, y), OBJ_64x32, OBJ_TILE(tile, 2, 10));
    middle = 80;
    AddOamEntry(POSITION(middle, y), OBJ_16x32, OBJ_TILE(tile + 8, 2, 10));
    right = 96;
    AddOamEntry(POSITION(right, y), OBJ_8x32, OBJ_TILE(tile + 10, 2, 10));
    y = 74;
    AddOamEntry(POSITION(left, y), OBJ_32x16, OBJ_TILE(tile + 4 * 32, 2, 10));
    AddOamEntry(POSITION(48, y), OBJ_32x16, OBJ_TILE(tile + 4 * 32 + 4, 2, 10));
    AddOamEntry(POSITION(middle, y), OBJ_16x16, OBJ_TILE(tile + 4 * 32 + 8, 2, 10));
    AddOamEntry(POSITION(right, y), OBJ_8x16, OBJ_TILE(tile + 4 * 32 + 10, 2, 10));
}
