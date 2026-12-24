#include "global.h"
#include "game/gfx.h"

void F_080992FC(void) {
    AddOamEntry(SCREEN_POSITION(40, 32), OBJ_64x64 | OBJ_ATTR0_WINDOW, 512);
    AddOamEntry(SCREEN_POSITION(104, 32), OBJ_32x64 | OBJ_ATTR0_WINDOW, 516);
    AddFlippedOamEntry(2097288, OBJ_64x64 | OBJ_ATTR0_WINDOW, 128 << 2, 128 << 5);
}
