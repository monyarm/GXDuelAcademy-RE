#include "global.h"
#include "game/gfx.h"
#include "video.h"

/* the digits of a number, the last one at x */
void DrawObjDigits(s32 x, s32 y, s32 number) {
    do {
        AddOamEntry(POSITION(x, y), OBJ_8x8, number % 10 + 48);
        number /= 10;
        x -= 8;
    } while (number != 0);
}
