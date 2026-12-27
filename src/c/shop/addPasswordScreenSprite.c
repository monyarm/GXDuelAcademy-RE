#include "global.h"
#include "game/gfx.h"

void AddPasswordScreenSprite(u16 palette) {
    AddOamEntry(SCREEN_POSITION(191, 97), OBJ_32x32, OBJ_TILE(0x94, 1, palette));
}
