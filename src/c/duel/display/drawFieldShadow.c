#include "global.h"
#include "game/gfx.h"

void DrawFieldShadow(void) {
    AddOamEntry(SCREEN_POSITION(40, 32), OBJ_64x64 | OBJ_ATTR0_WINDOW, 512);
    AddOamEntry(SCREEN_POSITION(104, 32), OBJ_32x64 | OBJ_ATTR0_WINDOW, 516);
    AddFlippedOamEntry(SCREEN_POSITION(136, 32), OBJ_64x64 | OBJ_ATTR0_WINDOW, 0x200, OBJ_ATTR1_HFLIP);
}
