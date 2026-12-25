#include "global.h"
#include "game/gfx.h"

void AddFlippedOamEntry(u32 position, u32 attr, u32 tile, u32 flip);

void DrawTutorialTextFrame(void) {
    s32 x, i;

    AddOamEntry(SCREEN_POSITION(8, 32), OBJ_64x64, OBJ_TILE(0x130, 1, 5));
    AddOamEntry(SCREEN_POSITION(8, 96), OBJ_32x16, OBJ_TILE(0x210, 1, 5));
    AddOamEntry(SCREEN_POSITION(40, 96), OBJ_32x16, OBJ_TILE(0x211, 1, 5));
    x = 72;
    for (i = 0; i < 3; i++) {
        AddOamEntry(SCREEN_POSITION(x, 32), OBJ_32x64, OBJ_TILE(0x131, 1, 5));
        AddOamEntry(SCREEN_POSITION(x, 96), OBJ_32x16, OBJ_TILE(0x211, 1, 5));
        x += 32;
    }
    AddFlippedOamEntry(SCREEN_POSITION(x, 32), OBJ_64x64, OBJ_TILE(0x130, 1, 5), OBJ_ATTR1_HFLIP);
    AddOamEntry(SCREEN_POSITION(x, 96), OBJ_32x16, OBJ_TILE(0x211, 1, 5));
    AddFlippedOamEntry(SCREEN_POSITION(x + 32, 96), OBJ_32x16, OBJ_TILE(0x210, 1, 5), OBJ_ATTR1_HFLIP);
}
