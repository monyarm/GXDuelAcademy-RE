#include "global.h"
#include "game/gfx.h"

void F_080BA76C(void) {
    s32 v0;
    s32 v1;
    AddOamEntry(SCREEN_POSITION(8, 32), OBJ_64x64, OBJ_TILE(0x130, 1, 5));
    AddOamEntry(SCREEN_POSITION(8, 96), OBJ_32x16, OBJ_TILE(0x210, 1, 5));
    AddOamEntry(SCREEN_POSITION(40, 96), OBJ_32x16, OBJ_TILE(0x211, 1, 5));
    v0 = 72;
    v1 = 2;
    do {
        AddOamEntry(v0 | 128 << 14, OBJ_32x64, OBJ_TILE(0x131, 1, 5));
        AddOamEntry(v0 | 192 << 15, OBJ_32x16, OBJ_TILE(0x211, 1, 5));
        v0 = v0 + 32;
        v1 = v1 - 1;
    } while (v1 >= 0);
    AddFlippedOamEntry(v0 | 128 << 14, 192, 21808, 128 << 5);
    AddOamEntry(v0 | 192 << 15, OBJ_32x16, OBJ_TILE(0x211, 1, 5));
    AddFlippedOamEntry(v0 + 32 | 192 << 15, OBJ_32x16, 22032, 128 << 5);
    return;
}
